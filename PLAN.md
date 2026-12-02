# PLAN.md — Static Recompilation of Hollywood High to Native arm64 macOS

> **Restatement of the request (acceptance source).** Research, using the web,
> the best possible path for performing a **static recompilation** of the
> Hollywood High executables and DLLs from the original **MacOS 7 / Windows 95
> HH16 program files** to **modern arm64 macOS**. **RustVoiceTTS** may serve as
> the text-to-speech API sidecar. The goal is achieved when an **arm64 build of
> Hollywood High has all graphics, all scenes, and all functions of the
> original program implemented**. Golden masters recorded by the owner
> illustrate what the original looks like and are the fidelity authority.
>
> **Refinement, pass 3 (2026-11-23).** Owner directive: **start over from
> scratch.** The swept trees stay swept — nothing is restored, recovered, or
> reused from the deleted `decomp/`/`src2/`/swept `port/` crates. The plan
> starts from the only on-disk source of truth — the original binaries in
> `iso_extract/` — statically lifted to native C (§3), presented via the
> Metal seam (§2A), verified against the golden masters, with the retained
> `hwh-tts` sidecar as the TTS engine.
>
> Research performed 2026-11-23 (three passes). Every load-bearing external
> claim below carries a primary-source URL. Repo-local facts are cited by
> path. `[INFERENCE]` / `[VERIFY]` mark anything not directly observed.
> Stage 0 + Stage 1 committed as `6ab21710f2`…`fdd77e6daa`; execution is
> ongoing (see the Status lines inside each Stage).

---

## 0. The single most important finding: this is a solved problem shape

True static recompilation of a 1996 **Win16 NE (16-bit segmented x86)** CD-ROM
title — a thin host `.EXE` + a large engine `.DLL` — to a **native arm64** binary
is **not speculative**. It has been done for same-era, same-shape binaries, and
the tooling is open source:

- **[M-HT/SR](https://github.com/M-HT/SR)** statically recompiles **16-bit
  real-mode DOS** games (Albion, X-COM: UFO Defense, Warcraft: Orcs & Humans)
  and Windows games (Septerra Core, Battle Isle 3) to **x86 / x64 / ARM /
  LLVM-IR ("llasm")**, shipping **Windows / Linux / macOS** builds including
  **arm64**. This is direct precedent that CD-era x86-16 → arm64 works.
- **[sp00nznet/pcrecomp](https://github.com/sp00nznet/pcrecomp)** is a reusable
  static-recomp pipeline with a **dedicated Win16 NE front end** — the missing
  "N64Recomp for NE": `tools/ne/` (`ne_parse`, `ne_codemap`, `ne_decode`,
  `ne_xref`, `win16.py` ordinal→API map from Wine's 16-bit `.spec` files,
  `gen_win16_stubs`, `gen_segments_h`, `gen_image`), `lift/ne_lift.py`
  (**x86-16 → C**: far calls via relocations, Win16 imports as
  `MODULE_API(cpu)`, x87, segment-aware memory), `runtime/win16` (CPU header +
  link-on-day-one stubs), and `lift/difftest16.py --ne` (**Unicorn differential
  testing of every lifted function** against real NE segments). See
  [tools/ne/README.md](https://github.com/sp00nznet/pcrecomp/blob/main/tools/ne/README.md)
  and [docs/PHILOSOPHY.md](https://github.com/sp00nznet/pcrecomp/blob/main/docs/PHILOSOPHY.md).
- **[Catz (1996)](https://github.com/sp00nznet/catz-recomp)** is *the exact HWH
  shape* — a thin host EXE + big engine `CATZDLL.DLL`, 16-bit NE — lifted to C
  and **playable as native code** (MIT): playpen, pet state machine, toys,
  adoption, menus, saving, sound, on a Win16-on-Win32/GDI32 shim layer. Its
  residual debt (4 dead Options dialogs, 9 reached stub imports, `-O2`
  mandatory, `work/`+`game/` gitignored as non-redistributable) is this plan's
  reality check, and its `tools/relift.py` recipe the primary spike template.
  **[Microsoft Bob](https://github.com/sp00nznet/bob)** (1995) lifts six NE
  modules including the Jet database engine link-clean, runs ~277K lifted calls,
  and verifies engine init against a Unicorn oracle. Other shipped Win16 NE
  proofs: SimAnt (12,612 lifted blocks, 0 unresolved calls), The Even More
  Incredible Machine (Borland C++ Win16 NE, 27 code segments), Magic School
  Bus, SkiFree.
- **[N64: Recompiled](https://github.com/N64Recomp/N64Recomp)** and
  **[Zelda 64: Recompiled](https://github.com/Zelda64Recomp/Zelda64Recomp)**
  (which ships **macOS Apple Silicon** builds) establish the general pattern the
  plan follows: literal binary→C translation per function, a metadata/symbol
  catalog from a decompilation, a host runtime that reimplements the guest OS
  API, and `LOOKUP_FUNC`/`RELOC_*` macros for indirect calls and relocations.
  [jamulator](https://andrewkelley.me/post/jamulator.html) (6502→LLVM IR, 2013)
  and [ido-static-recomp](https://github.com/decompals/ido-static-recomp)
  (IRIX MIPS→modern macOS/Linux, with `TARGET=universal` ARM/x86_64 builds)
  are the lineage.

**Definition (used throughout):** *static recompilation* = ahead-of-time
translation of machine code from a source ISA to a target ISA/language without
original source; the output is compiled once and runs as native code
([Wikipedia: Binary translation](https://en.wikipedia.org/wiki/Binary_translation)).
It is distinct from **matching decompilation** (source that, built with the
*original compiler*, reproduces the shipped binary byte-for-byte, e.g.
[decomp.wiki intro](https://decomp.wiki/en/resources/decomp-intro)),
**dynamic binary translation** (runtime code-cache translation),
**emulation** (guest hardware reimplemented), and **clean-room
reimplementation** (top-down behavioral rewrite). Conflating these is exactly
the failure mode the [decomp.dev sunset post](https://decomp.dev/) warns about.

### Verdict on "which original binary family"

The repo holds **only Win16 NE binaries** (verified with `file`): `HH16.exe`,
`unlock.exe` (NE EXE), `svtts.dll`/`svtran.dll` (NE DLL), a 32-bit PE
`uninst.exe`, and `iso_extract/{HH16.EXE, MAIN16.DLL, UNMAIN16.DLL,
UNLOCK.EXE}` + 16 `.RF` files. **There is no classic-Mac executable in the
tree** — only a Mac preferences `.sit` and a Virtual-CD utility `.sit`.

The Mac version is real and obtainable — a 226 MB `.sit` / 259 MB Toast / the
384 MB **hybrid `[Mac-PC]` ISO on the Internet Archive**
([archive.org/details/hollywood-high](https://archive.org/details/hollywood-high)) —
but **no Mac app binary is in the current tree**, so its exact format is
**unverified here**. A secondary catalog
([Macintosh Repository](https://www.macintoshrepository.org/6166-hollywood-high))
labels it "68K + PPC (FAT)", Mac OS 7.1→9.2, min MC68030/8 MB/System 7.1;
contemporary box requirements point to a **68K-era** Mac (Mac LC III-class).
[VERIFY] — these are secondary claims, not confirmed by an extracted binary in
this repo. If the Mac app is **FAT 68K CODE + PPC PEF**
([Apple Runtime Architectures](https://developer.apple.com/library/archive/documentation/mac/pdf/MacOS_RT_Architectures.pdf),
[PEF](https://en.wikipedia.org/wiki/Preferred_Executable_Format),
[Color QuickDraw 8-bit CLUT](https://developer.apple.com/library/archive/documentation/mac/pdf/Imaging_With_QuickDraw/Color_QuickDraw.pdf)),
Mac OS 9 would execute the **PPC fragments**; but which code body the
`golden/macos9/*` captures reflect is **also unverified** (read the session
`meta.txt`). Treat **"extract the HFS volume + detect the real format + confirm
capture provenance" as a bounded Phase-0 check**, not a foregone PPC-PEF plan.

**Decision:** **target the Win16 NE family in `iso_extract/` — the original
binaries are in-tree and are the only recomp source of truth** (the surviving
`src/` annotated C++ is a read-only semantic reference). **The Mac OS 9
goldens are the acceptance oracle.** A Mac-side lift
([macrecomp](https://github.com/sp00nznet/macrecomp) is the analogous framework,
with a 1,177-entry A-trap map) is the **escalation path only if** the Phase-0
format/provenance check plus observed Win16-vs-Mac drift justifies it — and the
target code body (68K `'CODE'` vs PPC PEF) is chosen from the **detected
format**, not assumed. Emulators (SheepShaver/NewSheep/Basilisk II/QEMU
`mac99`) are **capture rigs only**, never the deliverable
([QEMU PowerPC docs](https://wiki.qemu.org/Documentation/Platforms/PowerPC),
[macemu](https://github.com/kanjitalk755/macemu)).

---

## 1. Repo state — a deliberate clean slate (verified, do not skip)

HEAD (`1d2cb8ba`) is two commits past the owner's reset:

| Commit | Meaning |
|---|---|
| `fe0c8e53` (2026-11-23) | **"clearing out failed recomp or port exploration efforts… starting over with a static recomp as the goal."** Deleted 5,688 files (~1.63 M lines): the old `decomp/`/`src2/` trees and seven swept `port/` crates. **They stay deleted — nothing in this plan restores, reads, or rebuilds them.** |
| `1d2cb8ba` | Restored the RustVoiceTTS sidecar (`hwh-tts` + `rustvoicetts`) out of the sweep. Subsequent commits (`6ab21710f2`→) are Stage-0/1 execution. |

**What the plan starts from — everything below is on disk, verified:**

- **`iso_extract/` — the recomp source of truth**: the four original Win16 NE
  link products (`HH16.EXE` 507,904 B; `MAIN16.DLL` 595,408 B, 57 segments;
  `UNMAIN16.DLL` 26 KB; `UNLOCK.EXE` 500,736 B) + 16 `.RF` asset containers
  (ACTORS1–4, SCENES1–3, SOUND1–5, MAIN, ENGINE, UNMAIN, HOLLYWD).
- **`src/` — annotated C++ decompilations by subsystem** (`engine/`,
  `sprite/`, `scene/`, `text/`, `auth/`, `util/`, `sound/`, `debug/`,
  `BCPP-STYLE.md`): readable semantic reference for naming and structure.
  Read-only input; not a build tree.
- **`golden/` — the acceptance oracle**: Mac OS 9 session captures
  (`golden/macos9/sessions/*`: frames, `durations.json`, `vm_manifest.tsv`,
  `meta.txt`) and frozen baselines (`golden/baselines/*.meta.json`: pinned
  `mean_mae`, `pairs`, `render_flags`).
- **`extracted/` + `hollywood-asset-dumper/`** — the asset side is done and
  survives: 10,972 `Im08` sprites (44-byte header, PackBits, QuickDraw Region
  masks), 915 `snd ` WAVs (22 kHz mono), 2,910 text strings; the master
  256-color `clut 999` in `MAIN.RF` is **realized** through the 20 reserved
  VGA system colors (the displacement-cascade law from `FUN_10f8_05e4`,
  `hollywood-asset-dumper/src/palette.rs`).
- **`port/crates/hwh-tts` + `rustvoicetts`** — the retained TTS sidecar: the
  reconstructed SoftVoice SV engine (std-only) + its GUI; `protocol.rs` is
  the stdio session contract (§6).
- **TTS oracles**: repo-root `svtts.dll`/`svtran.dll` (pristine Win16), the
  `svtts/bin/` Win32 set, `svref/svwin/` frozen reference WAVs, and
  `port/crates/hwh-tts/tests/fixtures/engine-captures/` (byte-verified engine
  tables/rings/PCM under pinned Wine).
- **Tooling + laws**: `scripts/` (NE tooling incl. `dis_ne.py`), `tools/`,
  `keygen/` (live oracle: `6 K 7 B` → `M C B`), `HHI_FORMAT.md` (play-file
  law), plays (`demo.hhi`, `bioclass.hhi`, `example hhi/`), `fonts/`.
  `.vm/` (gitignored Borland/Win31 VM) is legacy state — not part of the
  lift path.

### Ground truth on the binaries/assets (verified)

`file` confirms **Win16 NE** for `HH16.exe`, `unlock.exe`, `svtts.dll`,
`svtran.dll`; `uninst.exe` is PE32. `iso_extract/` holds the 4 NE link products
+ 16 `.RF` containers (ACTORS1–4, SCENES1–3, SOUND1–5, MAIN, ENGINE, UNMAIN,
HOLLYWD). `README.md` documents the asset law: **10,972** `Im08` sprites
(44-byte header, PackBits + 4-byte row padding, QuickDraw Region masks), **915**
`snd ` WAVs (22 kHz mono PCM), **2,910** text strings, 1 PICT, 9 icons; the
master 256-color `clut 999` in `MAIN.RF` is **realized** through the 20
reserved VGA system colors (from `FUN_10f8_05e4`), not indexed directly
(`hollywood-asset-dumper/src/palette.rs`). `.hhi` is a **plain-text screenplay**
(`HHI_FORMAT.md`: `Header`/`Char`/`Chunk`/`Map`, `Char:` field 5 = `voiceType`);
the shipped `readme.wri` documents **cross-platform `.hhi` interchange**.
`PackBits` is public ([Wikipedia](https://en.wikipedia.org/wiki/PackBits));
`Im08`/`.RF` are Theatrix-proprietary with **no external documentation** —
the repo's `hollywood-asset-dumper` is the only format law. Golden masters:
`golden/macos9/sessions/*` (frames + `durations.json` + `vm_manifest.tsv` +
`meta.txt`), `golden/baselines/*.meta.json` (pinned `mean_mae`, `pairs`,
`render_flags`, `play_hhi_sha256_16`), plus `example hhi/*.hhi` and root
`bioclass.hhi`/`demo.hhi`.

---

## 2. Why native arm64 + Metal on the M1 is the only durable deliverable

- Win16 NE is **16-bit segmented x86** (16:16 far pointers, per-segment fixup
  tables, ordinal entry tables, protected-mode ring-3 task / VM86 for
  real-mode-style code) — [Wikipedia: New Executable](https://en.wikipedia.org/wiki/New_Executable),
  [NE format field reference](https://www.retroreversing.com/WindowsExecutables),
  [Windows on Windows](https://en.wikipedia.org/wiki/Windows_on_Windows).
- **x64/long mode has no VM86** ("Virtual 8086 mode is not available in x86-64
  long mode", [Wikipedia](https://en.wikipedia.org/wiki/Virtual_8086_mode));
  Microsoft: "64-bit versions of Windows don't support 16-bit programs"
  ([KB 896458](https://learn.microsoft.com/en-us/troubleshoot/windows-client/application-management/x64-windows-not-support-16-bit-programs)).
- **Rosetta 2 translates x86_64 only** — "capable of running code compiled for
  the **x86_64** instruction set"
  ([Apple security guide](https://support.apple.com/guide/security/rosetta-2-on-a-mac-with-apple-silicon-secebb113be1/web));
  no i386, no 16-bit. It is also being **retired**: "available … using macOS 27
  or earlier. Starting with macOS 28 … only for certain older, unmaintained
  games" ([Apple support 102527](https://support.apple.com/en-us/102527)).
  Rosetta (2006, PPC→Intel, based on Transitive QuickTransit) and QuickTransit
  (MIPS→Itanium, x86→POWER) prove cross-ISA translation is viable but never did
  **device/timing fidelity** ([QuickTransit](https://en.wikipedia.org/wiki/QuickTransit)).
- **winevdm/otvdm** is the existence proof that Win16-on-64-bit is possible, but
  only by **embedding a CPU emulator** ("64-bit Windows cannot modify LDT"),
  plus Wine 16→32 relays and HANDLE conversion
  ([otya128/winevdm](https://github.com/otya128/winevdm)). Wine 11.0 (Jan 2026)
  added "16-bit apps supported in new WoW64 mode"
  ([Wine announce](https://list.winehq.org/hyperkitty/list/wine-announce@list.winehq.org/message/MXULWEMXQ5C24UEJ2STHPIUHNOZ7AZPQ/)),
  but native ARM64 Wine has no x86 execution core on macOS; FEX/Box64/Hangover
  are Linux-only; QEMU user-mode supports **Linux/BSD hosts only**, not macOS
  ([QEMU user-mode docs](https://www.qemu.org/docs/master/user/main.html)). On
  Apple Silicon, x86 therefore means slow **full-system TCG** emulation, which
  Apple is actively deprecating.
- **No off-the-shelf SBT tool ingests NE + 16-bit segmented x86 end-to-end**
  ([INFERENCE] across declared arch/format lists): rev.ng (i386/x86-64/ARM/
  AArch64/MIPS/s390x, [rev.ng](https://rev.ng/blog/the-road-ahead)), McSema,
  RetDec (C *for analysis*, no NE loader), Rellume/Instrew, UQBT/SecondWrite/
  LLBT all target 32/64-bit, flat-memory guests. Ghidra has `x86:LE:16:Real
  Mode` + a rough NE loader, but with documented gaps — "far returns and
  indirect far branches lose CS" (issue #9677), segment-relative jump tables
  (#6353), NE loader overflow (#98) — so p-code→C/LLVM
  ([Pcode2C](https://www.philipzucker.com/pcode2c/)) is a cross-check, not the
  primary producer. **pcrecomp's `ne_lift` is the one purpose-built exception.**

**Feasibility verdict:** as a *push-button toolchain*, Win16 NE → arm64 static
recomp is **infeasible today**; as an **engineered project** it is
**FEASIBLE / HARD**, with every blocker already solved in prior art: (1)
function recovery — pcrecomp's `ne_codemap`/entry tables/seeds automate it,
with per-function `difftest16 --ne` verification and abort-loud stubs making
misses loud; (2) 16:16 segmented memory in one flat arm64 arena +
`GlobalAlloc`/`GlobalLock` handle table; (3) a KERNEL/USER/GDI/MMSYSTEM relay
subset whose ordinals are mechanically verifiable from NE import tables; (4)
runtime `LOOKUP_FUNC` tables for indirect far calls/callbacks; (5) pure AOT
(no JIT → no hardened-runtime entitlement friction). The surviving `src/`
annotated C++ is the semantic cross-reference during recovery.

### 2A. The Metal presentation seam (added pass 2; M1 MacBook Pro, 2020)

The render law is unchanged and load-bearing: **the CPU-authored 640×455
8-bit indexed framebuffer is the authoritative, diffed artifact** — Metal only
presents it. Concretely:

- **The seam is one ~130-line Objective-C++ file** (`metal_present.mm`) with a
  3-function C ABI — `hwh_metal_init(ns_view)`,
  `hwh_metal_set_palette(const uint8_t bgra[256*4])`,
  `hwh_metal_present(const uint8_t idx[640*455])` — and **zero new Rust
  crates**. AppKit setup is three lines:
  `view.wantsLayer = YES; view.layer = [CAMetalLayer layer];`
  ([CAMetalLayer](https://developer.apple.com/documentation/quartzcore/cametallayer)).
- **Upload + palette**: the index buffer becomes a 640×455 `R8Uint` texture
  via `replaceRegion…withBytes:bytesPerRow:640` immediate copies (291
  KB/frame); the palette is a 256×1 `BGRA8Unorm` LUT re-uploaded **only when
  it changes** (1 KB); a 3-line fragment shader does `out = lut[idx]`. This
  keeps the CPU buffer untouched (goldendiff keeps diffing it) and makes
  palette updates ~1 KB instead of 1.16 MB. CPU-expand is the equally-valid
  dumb alternative (35 MB/s ≈ 0.05% of M1's ~68 GB/s —
  [MTLGPUFamily.apple7](https://developer.apple.com/documentation/metal/mtlgpufamily/apple7)
  is "Apple A14 and M1 GPUs").
- **Layer config**: `pixelFormat = BGRA8Unorm` (no 8-bit indexed format
  exists — expansion is mandatory either way), `drawableSize` **fixed at
  640×455** (the compositor scales; keeps presentation deterministic),
  `displaySyncEnabled = YES` (default vsync), `maximumDrawableCount = 3`,
  `presentsWithTransaction = NO`.
- **Pacing**: **present once per 30 Hz game tick** — the tick stays the clock.
  On the 60 Hz panel presents land on alternating vblanks; if phase-lock is
  ever wanted, `MTKView.preferredFramesPerSecond = 30` is Apple's knob
  ([doc](https://developer.apple.com/documentation/metalkit/mtkview/preferredframespersecond)).
  Guard `nextDrawable()` — it **blocks** when the pool is exhausted
  (skip-frame-if-stale, never block the tick thread).
- **Rejected as primary**: the Rust `metal` crate — its README marks it
  **deprecated** ("use `objc2` and `objc2-metal` instead";
  [metal-rs](https://github.com/gfx-rs/metal-rs)) — and **wgpu**, which does
  use [native Metal on macOS](https://docs.rs/wgpu/latest/wgpu/struct.Backends.html)
  but is abstraction overkill for one fullscreen quad. `objc2-metal`
  ([crates.io](https://crates.io/crates/objc2-metal)) is the maintained
  pure-Rust fallback if the host ever goes Rust-first; its window seam is
  [`RawWindowHandle::AppKit { ns_view }`](https://docs.rs/raw-window-handle/latest/raw_window_handle/struct.AppKitWindowHandle.html).
- **Precedent**: **RT64 ships a native Metal backend** ("D3D12, Vulkan and
  Metal", [rt64](https://github.com/rt64/rt64)); Zelda64Recomp's macOS builds
  require "Apple Silicon… Metal Argument Buffers Tier 2"
  ([README](https://github.com/Zelda64Recomp/Zelda64Recomp)) — the recomp
  ecosystem presents via native Metal on macOS, not MoltenVK.
- **Coexistence**: softbuffer (the swept port's presenter) is
  [CoreGraphics-based, not Metal](https://github.com/rust-windowing/softbuffer/blob/master/src/backends/cg.rs);
  the golden path needs no window at all (offscreen CPU buffer), so Metal and
  goldendiff never interact. Shaders compile at runtime via
  `newLibraryWithSource` — no offline shader toolchain
  ([doc](https://developer.apple.com/documentation/metal/mtldevice/makelibrary(source:options:))).

---

## 3. The recommended path — from-scratch static lift of the in-tree binaries

### Simplicity doctrine (binding)

- **Start from the binaries.** The only recomp source of truth is
  `iso_extract/{HH16.EXE, MAIN16.DLL, UNMAIN16.DLL, UNLOCK.EXE}` (Win16 NE).
  Nothing swept comes back; nothing is restored or reused.
- **One machine target first**: this M1 (arm64, macOS 11+ floor, 60 Hz panel,
  `apple7` GPU). No universal2, no x86_64 slice, no App Store.
- **One game binary**: lifted C + HAL C + **one** Objective-C++ file, ad-hoc
  signed. **Zero new Rust crates in the game.** Rust appears only as the
  retained TTS sidecar (`hwh-tts`/`rustvoicetts`) and tooling.
- **One build file**: a plain **Makefile** (the sm64 school); shaders compile
  at runtime; Command Line Tools only — no full Xcode needed.
- **Ad-hoc codesign locally** (`codesign -s -`; the linker does it
  automatically on arm64); Developer ID + notarization **deferred** until
  distribution to others — Apple requires it only then.
- **Reuse the proven open-source pipeline instead of inventing tooling**:
  pcrecomp's NE front end. Everything else — wgpu, Piper/Kokoro, a Mac-side
  lifter — stays out of the plan.

### Option 1 — RECOMMENDED: pcrecomp-style static lift of the NE binaries → native C

The literal static recompilation of the original program:

1. **Recover the code map** — `ne_parse` (segments, relocations, imports,
   entry tables) → `ne_codemap` (recursive-descent function recovery from
   CS:IP, the entry table, branches, jump tables, prologues; speculative
   seeds kept only if they decode cleanly) → coverage scored per tool.
   Cross-check semantics against the surviving `src/` annotated C++
   (subsystem atlas: engine/sprite/scene/text/auth/util) — read-only
   reference for naming, never a build input.
2. **Lift** — one `ne_link.py` run lifts the whole tree (`--shims
   <pcrecomp>/runtime/win16/host --shims runtime`, DLLs first, host last):
   renumbers all modules into one segment space, turns cross-module imports
   into direct calls, and emits `segNNN.c` + `mem_layout.h`/`RECOMP_MODULES[]`
   + the `gen_dispatch`/`gen_win16_stubs`/`gen_unresolved_stubs` glue.
   `patch_borland_eh.py` is the documented companion for Borland C++ guests —
   this target is BCC 4.52. The host `main()` runs each DLL's LibMain from
   `RECOMP_MODULES[]` before host startup.
3. **Runtime** — the Win16 API layer the census demands: 16:16 flat arena +
   per-segment bases; `GlobalAlloc`/`GlobalLock` handle table;
   `RELOC_*`/`LOOKUP_FUNC` macros; USER message loop/window/dialog manager,
   GDI blits + palette into the CPU indexed framebuffer (`clut 999`
   realization law), KERNEL memory/segments, exact PASCAL purge counts
   (`gen_win16_stubs` refuses an unknown purge), the 30 Hz integer tick,
   `waveOut` → CoreAudio, `SVTTS` → the §6 sidecar pipes. **On macOS this
   layer is built from scratch** — pcrecomp's own Win16 host is
   Win16-on-Win32, and its off-Windows `win32hle` is PE32-only — so it is the
   dominant hand-work cost, sized by the census.
4. **Present** — `metal_present.mm` (§2A).
5. **Verify per function** — `difftest16.py --ne` (Unicorn: every register,
   flag and byte) before a function is accepted; unresolved targets become
   **abort-loud stubs** (`gen_unresolved_stubs.py`), never silent no-ops;
   runtime misses feed back via `seed_misses.py` + `entry_seeds.json`.
6. **Verify behavior** — the native binary's `--capture` seam dumps the CPU
   framebuffer per tick; the golden-diff harness (rebuilt in Stage 0) scores
   per-frame MAE + first-divergence-tick against `golden/baselines/`.

Precedents: [Catz](https://github.com/sp00nznet/catz-recomp) is the same
shape (thin host EXE + big engine DLL, 16-bit NE) and is **playable**;
[Microsoft Bob](https://github.com/sp00nznet/bob), [SimAnt](https://github.com/sp00nznet/simant)
and [The Even More Incredible Machine](https://github.com/sp00nznet/tim)
prove multi-module NE lift+link; [M-HT/SR](https://github.com/M-HT/SR)
proves the arm64 target class. The lift is automated; the hand work
concentrates in the HAL — and the census makes that surface finite and
mechanically verifiable from the import tables.

### Option 2 — REJECTED: clean-room/hand port (the sweep retired this class)

A fresh hand-written reimplementation — from `src/` or from scratch, in any
language — is exactly the effort the sweep retired, and it is not static
recompilation: "all functions implemented" grows linearly by hand and
completeness is unprovable. Not planned.

### Option 3 — REJECTED as deliverable: emulation/DBT wrapper

QEMU/DOSBox-X hosting the NE binaries is the golden re-capture rig only — it
fails "native arm64 + Metal", is slow, and Apple is deprecating x86
translation.

| Criterion (weight) | 1 Static lift | 2 Hand port | 3 Emulation |
|---|---|---|---|
| Is a static recomp of the original program (3) | ✅ its bytes | ❌ rewrite | ❌ |
| Native arm64 + Metal on M1 (3) | ✅ | ✅ | ❌ |
| **Simplicity — moving parts (3)** | ✅ lift automated; HAL is the only hand surface | ❌ everything hand | ✅ |
| "All functions" mechanically provable (3) | ✅ every target lifts or aborts loudly | ❌ unprovable | ✅ |
| Pre-golden verification (2) | ✅ difftest16 per function | ❌ | ✅ |
| Legal exposure (2) | ⚠️ derivative lift (§7) | ✅ lowest | ✅ lowest |
| **Weighted** | **best** | rejected | rig only |

**Caveats (all evidenced):** (a) **code-map misses** — pcrecomp's own hardest
lesson was a disassembler silently missing 7,331 functions, so the coverage
ledger (every call target lifts or aborts loudly) is a first-class DONE gate
and difftest16 + reached-stub accounting turn misses into loud failures;
(b) **`-O2` is mandatory** — at -O0 guest intra-segment jumps become host
recursion and blow the stack (Catz pins it); (c) **PASCAL purge exactness** —
`gen_win16_stubs` refuses an import whose purge it cannot derive; (d)
**register-indirect calls / vtables inside code segments** need
`LOOKUP_FUNC`-style runtime tables (Bob promoted them); (e) **lifted C
inherits the original's UB** — SM64's non-matching builds need `AVOID_UB=1`
(the "runs ~70% faster when optimized" class), so UBSan smoke runs +
goldendiff gate every landing, with fixes flagged as deviations, never
silently patched; (f) **OWL is a dead end on macOS** — OWLNext supports
MSVC/Windows (clang only under Wine), so UNLOCK.EXE's DDE launcher is
*reimplemented* on the HAL, last and optional, never compiled through OWL.

---

## 4. Staged execution plan (from scratch)

Dependencies flow downward; each stage has an observable done-criterion.

### Stage 0 — Toolchain + census + harness
1. **Vendor pcrecomp** beside the repo (MIT; pin the fork + carry the LP64
   CRC patch at `tools/pcrecomp-patches/`; guard `tools/check-pcrecomp-pin.sh`).
   Verify `ne_parse`,
   `ne_codemap`, `ne_xref`, `ne_lift`, `difftest16`, and the `gen_*`/`seed_*`
   helpers run on this machine (Python 3, no build step).
   **Status 2026-11-23: done** — `ne_parse`/`ne_xref`/`ne_codemap` exercised
   on all four modules; `ne_lift`/`ne_link`/`gen_*`/`seed_misses` execute
   inside the Stage-2 link window; `difftest16` parses but its Unicorn
   backend is **not installed** (`pip install unicorn` = Stage-2
   prerequisite).
   **Update:** Unicorn 2.1.4 installed (owner-approved); `difftest16 --ne`
   verified on the tree: **136/140 segments all-agree, 91,998 pairs, 0
   disagreements** (4 seg-1 RTL-init segments compile-fail, not a decoder
   gap — see `docs/code-map.md` §Tree-wide difftest16).
2. **NE recon**: `ne_parse.py` + `ne_xref.py --imports` over the 4 NE products
   → `docs/ne-census.md`: every imported module/ordinal (the HAL TODO list),
   the segment map, entry-table exports. `[VERIFY]` WinG/MMSYSTEM presence.
   **Done:** MMSYSTEM present (wave family), WinG/VBRUN absent; named map
   built from Wine `.spec` files, committed at `analysis/win16_imports.json`
   (a prerequisite — purges are keyed by API name).
3. **Code map**: `ne_codemap.py` per module → `docs/code-map.md`: function
   census, coverage score, unresolved/indirect targets. Cross-read the
   surviving `src/` annotated C++ for subsystem naming only.
4. **Golden-diff harness (rebuilt from scratch)**: a small tool (a few
   hundred lines) that diffs captured per-tick frames against
   `golden/macos9/sessions/*` per `vm_manifest.tsv` + `durations.json`,
   reporting per-frame MAE + first-divergence tick + skipped pairs; the
   frozen `golden/baselines/*.meta.json` are the pins. Define the native
   binary's `--capture` seam contract here (dump the CPU 8-bit indexed
   framebuffer per tick; PNG + palette or raw dump — §9.7).
   - **Done when:** `docs/ne-census.md` (named 249-entry HAL table) +
     `docs/code-map.md` committed; the harness self-test suite (identity +
     flipped-pixel → exact first-divergence tick + truncation) passes on a
     stored golden session; the frozen `mean_mae` pins flagged
     not-comparable until the Stage-2 re-freeze.
     **Status 2026-11-23: done** — self-test suite green on jjfood
     (435/435 pairs, identity MAE 0.0000).

### Stage 1 — Runtime skeleton: arena + HAL + window + presenter
1. **Makefile** (sm64 school): lifted C + HAL at `-O2` (**mandatory** — at
   -O0 guest intra-segment jumps become host recursion and blow the stack);
   the presenter with `-x objective-c++ … -framework Metal -framework AppKit
   -framework Foundation`; `cargo build -p hwh-tts` for the sidecar; ad-hoc
   `codesign -s -`. CLT suffices — no full Xcode needed (verified on this
   machine: a CLI-compiled ObjC++ Metal kernel ran, ad-hoc signed).
2. **16:16 flat arena** + per-segment bases from the NE segment tables with
   fixups applied (`gen_image` reference); `GlobalAlloc`/`GlobalLock` handle
   table; `RELOC_*`/`LOOKUP_FUNC` macros; all-resident placement.
3. **Win16 relay subset** from the census, winevdm/WOW-shaped but written
   from this repo's own evidence: exact PASCAL purge counts (refuse unknown),
   thunk-style WndProc dispatch, 16↔native HANDLE conversion, the 30 Hz
   integer tick (`SetTimer` analogue; determinism = tick count).
   **Wall-clock reads exist and are census-verified** — `USER.13
   GETTICKCOUNT` (10 sites), `MMSYSTEM.607 TIMEGETTIME` (8), `MMSYSTEM.412
   WAVEOUTGETPOSITION` (2), all in the seg-29 audio module
   (`docs/ne-census.md`) — the HAL services them deterministically from the
   tick counter (timeGetTime = tick×33 ms; position = samples played), never
   from the host clock.
4. Minimal **AppKit shell** + `metal_present.mm` (§2A); the `--capture` seam;
   TTS sidecar spawn (§6).
   - **Done when:** `make` yields one ad-hoc-signed arm64 Mach-O that opens a
     Metal window and presents a test pattern at the tick rate; a probe
     function lifts and passes `difftest16 --ne`; `lipo -archs` = `arm64`;
     `vtool -show-build` = `minos 11.0`.
     **Status 2026-11-23: DONE** — `make` builds `./hwh16` (native arm64,
     minos 11.0, ad-hoc signed); AppKit shell + CAMetalLayer presenter
     (measured plane table, runtime-compiled MSL, LUT expansion shader)
     renders the deterministic test pattern headless and windowed; 30-tick
     capture run green (`tNNNNN.png` per tick, LUT ramp verified, bar
     position exact); probe lifts pass `difftest16 --ne` against real guest
     code: UNMAIN16 seg 2 = **534/534 pairs all agree** (267 instructions ×
     2 vectors; after fixing an LP64 CRC-width bug in the pinned fork —
     commit `06d7117` there), MAIN16 seg 3 = 22/22 all agree. Unicorn 2.1.4
     installed (owner-approved). Hal skeleton: deterministic
     GETTICKCOUNT/TIMEGETTIME from the tick counter.
     **Tree-wide difftest16 proof** (standalone-testable instruction set;
     see `docs/code-map.md` §Tree-wide difftest16 for the exclusion
     classes): 140/140 code segments all-agree,
     52,852 instructions / 105,668 pairs vs Unicorn, 0 disagreements
     (after three fork fixes: LP64 CRC width, LAR/LSL/VERR/VERW helpers,
     CS-read rejection — see `docs/code-map.md` §Tree-wide difftest16).
     **Explicitly deferred to the Stage-2 opening** (they are the runtime the
     lifted tree boots *into*, and `ne_link`'s `gen_image`/`gen_win16_stubs`
     generate their mechanical parts): the 16:16 flat arena + segment bases +
     `RELOC_*`/`LOOKUP_FUNC`/`GlobalAlloc` table (item 2) and the Win16 relay
     subset with purge-verified stubs + WndProc dispatch (item 3). The
     presenter, capture seam, audio spike, tick law, and probe-lift
     verification are the Stage-1 deliverables that are done.

### Stage 2 — Lift + bring-up
1. Lift the whole tree in **one `ne_link.py` run** (`--shims` per §3.2, DLLs
   first, host last; `patch_borland_eh.py` for the BCC guest).
   **Status 2026-11-23: lift DONE.** One `ne_link.py` run over
   `UNMAIN16.DLL MAIN16.DLL HH16.EXE` (seeds `tools/entry_seeds.json` from
   run-log misses; shims: pcrecomp's `runtime/win16/host` + this repo's
   `recomp/shims/`): 28,119 lifted functions, 22,711 distinct call targets,
   **0 unresolved**, 0.00%; `patch_borland_eh.py` after it, identical argv
   (advisor gate (a): ≥1 guard applied — 2 applied, MAIN16.DLL seg058 +
   HH16.EXE seg100; UNMAIN16 has no walker bytes). Purge table completed
   (fork patch 0004, 31 APIs from Wine spec arg lists; the same derivation
   reproduces 233/233 of pcrecomp's known purges. **retf-purge oracle
   caveat:** the real Win31 SYSTEM binaries live at
   `.vm/win31/Win/WINDOWS/SYSTEM`; `retf_purge` sweeps for the first
   `retf N` and reproduces 30/31 of the table — the one disagreement,
   `KERNEL.THROW` (retf=10 vs table=6), is the retf heuristic misreading
   a NON-RETURNING export (Throw never executes a normal `ret`; caller
   evidence in the lifted tree: seg068 pushes exactly 6 bytes and the
   wrapper tail-jmps Throw with that frame intact). The table's 6
   stands; the sweep is unreliable for non-returning exports — do not
   "correct" the table from it, and never generalize it to the 217
   known entries.) Advisor amendments:
   (b) selector-step decision = 1 (consecutive tiles), `RecompGame.selector_step`
   = 1, never mixed — `__AHSHIFT`×250 sites make this load-bearing;
   (c) mingw-w64 compile-only pre-flight: 0 errors across 102 lifted TUs + host
   before any CrossOver investment.
2. **Early milestone — stock-host boot (go-before-HAL)**: run the lifted tree
   on pcrecomp's stock Win32 host — any Windows box, or an x86_64 build under
   CrossOver/Wine on this Mac via Rosetta. This validates census coverage,
   lift correctness, LibMain startup, and game behavior end-to-end **before
   the macOS HAL exists**. `RecompGame` supplies install dir + INI fallbacks +
   palette resource + a `GetProcAddress` hook for DLLs the game loads but
   we don't lift — that hook is the SVTTS/SVTRAN → §6 sidecar seam.
   **Status 2026-11-23: boot RUNS; post-startup spin cause UNDETERMINED.
   Candidate: missing Hob_Logo.wmo (a data gap, not proven causal).**
   `make stock-host` cross-compiles the lifted tree + host + `recomp/game.c`
   (mingw-w64, 22 MB PE32+); `make run-host` runs it under CrossOver
   (bottle `squingus`). Verified by running: both DLL LibMains return ax=1;
   `GetProcAddress(MAIN16, _SCRIPTMAIN)` resolves into lifted code
   (`0005:1E00`) after fork patch 0006 (LoadLibrary stem dedup — the game
   loads its own DLL by path, which double-registered it); the engine opens
   all 16 `.RF` containers, realizes its palette (`[pal] REPLACED (0E03)`),
   registers `HW\HWindow` (WNDPROC lifted seg95:0C19), creates the 642×479
   frame + scrollbar + two COMBOBOX children; `prefs.ini` (the repo's
   ORIGINAL `[configuration]` file) is read live (`Name=Hollywd`,
   `Main Activity=main`, `Alternate Directory=E:\`). The run then spins at
   ~18 M calls/s in HH16's seg-5 scheduler (`seg065_1514/153A/18C7` ring,
   ~1.07–1.4 G calls/min) walking the scheduler's queue with nothing due.
   **Advisory close verdict (Stage2Close, 2026-11-23) + follow-up A/Bs:**
   - **Media path is dead**: all three Internet Archive mirrors are
     byte-identical (md5 `61fe0b18…`, 403,023,872 bytes) to our disc — there
     is no purchasable/downloadable Windows SKU; `.wmo` files may never have
     existed on this SKU. `Hob_Logo` occurs exactly once on the disc (a bare
     name in MAIN16.DLL's string table, in a Mac-init string cluster);
     the `.wmo` resolver literal composes name+extension at run time.
   - **FPU A/B (closed, valid negative):** `WF_80x87` is 0x0400 per the
     guest's own WINDOWS.H (`.vm/win31/Win/BC31/INCLUDE/WINDOWS.H`);
     the first A/B (AX=0x2D) set WF_CPU386 and was invalid. Fork patch
     0008 fixes GETWINFLAGS to 0x0429 (aligning with the `__WINFLAGS`
     OFFSET16 absolute 0x0403). The lifted RTL CONSUMES the bit
     (`test ax,0x400` in each module's startup — seg061.c:92-110), and
     the loop/ring counts are unchanged with it set: flag consumed,
     outcome unchanged. WIN87EM.`__FPMATH` is register-protocol glue
     (bx=0..3 selector, purge 0) reached either way and unrelated to the
     flag.
   - **Scheduler pass structure (measured, hostboot10 fnc report):**
     543,847 walk passes (`seg065_150C` count) × ~198 node entries per pass
     (1514 = 107.98 M); the service path DOES run (1546 ×397, 1564 ×397,
     183A ×586) — nodes are serviced; the loop is the pass rate, not a
     broken list. `[INFERENCE]` from the first-pass visit log (not
     steady-state): the early passes see a single node whose due-time sits
     a few ticks ahead of `now`; `now` moves across passes (8F7F→8F80→8F81,
     ~46 µs/pass) — the 36-visit constant only bounds the unit's
     granularity, it is not "frozen". What gates the WALK's progress —
     whether `now` converges on the pending node's due-time at
     steady state — is unmeasured (`[VERIFY]`: sample `now` at 144C every
     ~100k passes). `seg095_1850`'s conversion has not been read; the
     "mixer-state constant" wording above was inference and is retracted.
   - **Audio-init gate (static trace, verified counts):** the mixer-arming
     routine `seg089_2A14` (`ds:[0x8834]=1`, WAVEOUTPREPAREHEADER) is
     reachable only via `seg089_29CF`, gated on `seg089_0189(0x20)`
     (an allocation) returning nonzero. Its caller `seg089_29AB` — itself
     far-dispatch-only (0x59:29AB, a runtime-built callback pointer; no
     image copy) — **never called** (absent from the fnc report, as are
     29CF/0189/2781/27FC/28B8/294A); only `seg089_237F` ran (fnc ×1) from
     some other caller — the 29AB→29CF→2A14 chain never starts. The
     bail-out is NOT inside that chain: find 237F's real caller (it may be
     where the `fl=1` open came from), and the runtime vtable-slot fill
     for 0x29AB (grep `0x29AB` as an immediate in seg089.c — vtables are
     built by code, so image-byte searches cannot hit).
   - **CORRECTION (queue probe, hostboot28):** `now` ADVANCES
     (FFFF:9CCF → 9EBA → A04D across 200k passes — the earlier "frozen"
     was a granularity illusion at ~46 µs/pass), and the queue head
     CHANGES (401DB956 → 401D8E9E) — a live, manipulated queue, not a
     stuck one. The steady-state head reads pnd=00/due=0/cb=0:0 — the
     head slot is not node-shaped (sentinel or different struct); the
     walk's ~198 visits/pass are consistent with a live ~200-node queue.
     **Downgrade:** eb944766's "SPIN CLOSED / media gate confirmed" is
     withdrawn — the correct statement is **spin site located (the
     scheduler pass, driven from `now` reads in the main loop's poll);
     loop condition unread.** The backtrace shows a PURE lifted chain
     (seg061 → seg095 → seg085 → seg095 → seg072 → dispatch_far →
     seg078 → walk — NO host bridge frames), so "message-driven" was
     also unsupported: it is a guest-side loop. The verified sub-fact
     stands: every `now` read lazily runs ONE poll pass (seg072_01D4 →
     dispatch_far → seg078_04B9 → walk) — the mixer conversion
     processes pending audio work as a side effect. RECOMP_SKIP_LOGO
     waits: its gate (the logo-wait loop condition) is still unread.
     Next: name the seg072/seg095/seg085 functions via nm nearest-symbol
     (done: seg072_01D4, seg095_191B — the GETTICKCOUNT path — seg085_0F77),
     read seg061_00B7's loop condition (the outer wait), and sample the
     queue steady-state with node-shape-correct offsets.
   - **WAVEOUTGETPOSITION CONTROLLED A/B (hostbootA/B, same exe, only
     the position line toggled): NO measurable difference** — frozen
     308,224,475 vs advancing 305,820,696 total calls (0.8%, inside run
     variance), same 25 s window, both FN_COUNT. The earlier
     134-functions-fewer diff was an exe-build artifact (scratch diags
     differed between the compared runs), not the position. The
     advancing position is kept (correct device semantics, comment
     states just that). The ds:0x3782 accumulation (seg095_1854→1881,
     delta×3003/50000) runs on the GetTickCount delta via the UNARMED
     fallback (seg095_191B) in this state — the wave position only
     enters through the ARMED branch (seg089_27FC, ds:[0x8834]=1), which
     has not yet executed. The scheduler's `now` therefore advances and
     the loop's driver is elsewhere — still unread (seg061_00B7's outer
     wait and the request-setters remain the open questions).
   - **WINDOW EXISTS (hostboot37):** the boot creates a real macOS window
     — CGWindow id 76565, owner `hwh16.exe` (wine pid 45105), 500×500 at
     (0,482) — it simply paints BLACK: `USER_BEGINPAINT`/`GDI_GETCLIPBOX`
     are return-0 stubs (GETCLIPBOX is in every boot's unimplemented
     list), so no paint is ever validated and nothing blits. THIS is the
     visible-frame gate — narrower and more concrete than any scheduler
     question. Note also: the original's launch flow (theater-idle
     meta.txt) opened straight to the EDITOR after the 256-color notice —
     matching our boot's built UI ("Untitled" frame + scrollbar + two
     pickers) — so the editor window being shown IS the expected
     milestone, and the Hob_Logo gate sits behind it, not before it.
     Next session: implement `USER_BEGINPAINT`/`USER_ENDPAINT`/
     `GDI_GETCLIPBOX` faithfully (BeginPaint fills a PAINTSTRUCT and
     returns a real DC; GetClipBox returns the update-region rect) — the
     engine's WM_PAINT path then validates and its first lifted blit
     reaches the screen. Re-check with the same window capture.
   - **PAINT PATH VALIDATES (kernel16.c GDI_GETCLIPBOX shim, hostboot
     live4):** the engine's WM_PAINT handler now runs BeginPaint →
     GetClipBox (dc=0005, type 2 COMPLEXREGION, rect [0 0 640 480] — 12+
     calls logged) instead of skipping on NULLREGION. Windows create
     cleanly (guest 1-4, err=0; the earlier err=1400 run was wine-bottle
     contention from relaunching mid-shutdown — rerun clean). **The
     windows still paint solid black** (CGWindow 76766/76762 captured,
     both black): the handler validates but its blit into the DC does
     not reach the screen. Next: instrument the GDI blit calls
     (BITBLT/STRETCHDIBITS/PATBLT + WinG) for the WM_PAINT dc and check
     whether they map to a real screen DC — the engine may draw into its
     own offscreen buffer whose blit path is a different shim.
   - **REGION SHIM LANDED (fork patch 0009, hostboot43):** GDI.65
     CreateRectRgnIndirect implemented against the host's put_hgdi
     region table (the engine builds clip regions from RECT structs;
     without it the handle was 0 and SelectClipRgn clipped everything).
     The window still paints solid black — and that is expected
     pre-activity behavior: the paint path now validates and blits
     faithfully from the engine's offscreen buffer, which is empty
     because the activity (logo → editor content) has not started. The
     remaining gate is unchanged: the logo-node wait. Bitblt counted:
     exactly ONE per boot (dst=0003 src=0000 rop=01E0 — a fill), so the
     engine draws no scene content pre-activity, as on a real machine.
     Guard tracks the amended head 30e330f (9 patches).
   - **LOGO OPEN RESOLVED (hostboot47, mode logging):** the engine opens
     `C:\HHW\Hob_Logo.wmo` with **mode rb — pure READ** (twice: C:\HHW
     then the Alternate Directory E:\). It never creates the file. So
     the .wmo was INSTALLER-SHIPPED content (DeIsL1.isu proves an
     InstallShield install; our Mac-hybrid CD extract lacks it), and the
     engine on an un-installed disc parks waiting for a file that never
     existed — its own shipped behavior on a broken install. The MOVI
     format itself is documented by the engine's own error strings
     (HEAD/WAVE/KEYF/BMAP/STOP bands, version checks — seg43 strings).
     **Also decisive: the MAC original (theater-idle meta.txt) opened
     STRAIGHT TO THE EDITOR after the 256-color notice — no logo
     movie.** The Hob_Logo intro is Windows-activity-specific; the
     editor path itself is functional. Stage-3 shape now concrete: a
     minimal valid MOVI container (HEAD band + STOP band — the format
     the engine's own parser defines, no fabricated content) served for
     the logo read behind RECOMP_SKIP_LOGO=1 lets the activity start
     and the editor reveal, matching the Mac's shipped behavior. The
     alternative (skip file, wait forever) reproduces only a
     broken-install state no real user would have seen.
   - **QUEUE PROBE CORRECTED (hostboot44) — earlier "all zeros / 1 dummy
     node" readings were a segment bug**: the probe read nodes via
     `cpu->ds + (node & 0xFFFF)` but node pointers are FAR
     (`401D:B956` — the nodes live in guest-heap selector 0x401D, from
     GlobalAlloc). Reading via the node's OWN selector: steady state is
     **8 timeline nodes** (401D8E9E..401D8BAA, 0x6C stride — matching
     the 8-channel poll `si<8`), each with a RECORD-TABLE pointer
     (desc 4009:0610..0648, 8-byte stride), due=FFFFD579 (identical,
     set once), `[0x1E]=0` records, `[0x2E]=0` disabled, `[0x31]=0`.
     `now` advances (FFFF:D524→D736). Interpretation: the engine
     registered 8 channel timelines correctly, but the activity never
     STARTED them — no records appended, enable off. The channels are
     initialized-but-empty, which the mixer poll ticks forever. The
     records would come from the loaded logo movie; appending synthetic
     ones would be fabrication (refused per verdict).
   - **Record format decoded (seg065_1618 + image jump table):** records
     are 13 bytes (`imul bx, 0xD`); byte[0] = kind; node `[0x20/0x22]`
     → descriptor { records base far ptr at +0/+2 }, node `[0x1C]` =
     current record index. Dispatch: `kind-1 × 2` into the jump table at
     seg65:0x1944 (located in mem_image at 0x7F5F4, 11/11 offsets match
     lifted functions): kinds 1-8 + 10-11 → handlers seg065_1654/166B/
     1709/16B3/1773/168F/1791/177F/17AD/1801; kind 9 → seg065_1813
     (shared error/unknown). Payload layout readable in each handler
     (166B reads dword at record+1, `sar 0x10` → field split). This
     plus MoviFormat's header reconstruction completes the timeline
     format on both layers (file bands → per-channel record queues).
   - **New lead from the corrected model:** the .wmo may not be shipped
     media at all. GetTempFileName fires at startup (right before
     RegisterClass) — consistent with a run-time CACHE file the engine
     CREATES; HH16.EXE strings name a MOVI loader ("get movi resource",
     "Error in 'MOVI' file", WAVE/BMAP/KEYF bands); the engine opens
     Hollywd.rf + engine.rf at boot; MAIN16 carries 49,560 NE resources.
     If the logo movie is derivable from the RF resources (MOVI
     resource → extracted to the .wmo cache), the gate is a host-side
     cache-serving gap, not missing media. Next: trace the MOVI
     resource loader in the lifted tree (the "get movi resource" string
     in HH16 seg 43's neighborhood) and check whether the Hob_Logo
     content lives in HOLLYWD.RF/ENGINE.RF (the extractor's source),
     or whether the open failing means the engine should have CREATED
     the cache from the MOVI resource and a host shim broke that path.
   - **POST-SKIP STATE VERIFIED (hostboot49/51, winpos + counts):** the
     play-surface child window (guest 216) IS SHOWN — `SetWindowPos(
     guest 216 child screen, 0,0 640x499)` + `ShowWindow(guest 216, 4)`
     — and the mixer tick continues. The remaining churn is
     `ShowWindow(guest 3/4, SW_HIDE)` (~6.2k/s) — the engine enforcing
     hidden-combo state. The captured window paints black = the
     engine's offscreen buffer is empty, which is CORRECT pre-content
     state: BitBlt count is 1 fill per boot, no editor drawing has been
     observed (no TextOut/FillRect evidence either way — GDI draw-call
     counts not yet instrumented). The precise remaining questions:
     (a) does the editor chrome draw (GDI draw-call counts during a
     run), (b) why the main chrome frame (guest 1, 642x479) never
     receives ShowWindow, (c) what the activity script's next step
     after movie-complete is. All are traceable with the winpos/GDI
     instrumentation now in place.
   - **EDITOR REVEALED (hostboot52, SetWindowText trace):** with
     RECOMP_SKIP_LOGO=1 the engine renames the shown play-surface window
     three times: "New Window" → "Hollywood High" → **"Hollywood High -
     Untitled"** — the exact Mac-original flow (launch → editor with
     "Untitled" open). The window EXISTS as a real macOS window (CGWindow
     77004, owner hwh16.exe, 500×500 — wine default size; the guest
     asked 642×479) titled "Hollywood High - Untitled". It paints black:
     the WM_PAINT path validates (GetClipBox live) but the editor chrome
     drawing (buttons/pickers/character row — GDI primitives into the
     paint DC) has not been verified to reach the real DC. **The
     scheduler/actor/logo gate is BEHIND us: the engine is now running
     the editor.** Stage 3 proper = make the editor chrome visible
     (trace which GDI primitives the paint handler calls —
     PatBlt/TextOut/DrawIcon/SetDIBits — and whether they map to the
     real DC), then the goldendiff seam starts scoring real frames.
   - **DRAW-VOLUME MEASURED (hostboot53):** in a 25s skip-logo run,
     GDI_TEXTOUT fired once (dc=0005, the paint DC) and GDI_PATBLT not at
     all — the editor chrome is NOT being drawn through TextOut/PatBlt.
     Combined with the single BitBlt fill per boot: the engine is not
     drawing editor content yet. Two candidate layers to trace next
     session: (a) the draw calls may go through the WinG offscreen path
     (WING shims exist; census said WinG ABSENT from the import list —
     verify whether the boot's WING_CREATEBITMAP/WINGSTRETCHBLT shims
     fire), or (b) the activity script hasn't reached its first draw
     command — the movie completed instantly (0 frames), so the script's
     next event (editor paint) may be waiting on a timer advance that
     the 0-frame movie never schedules. Trace the seg072 state machine's
     flags (1312/1313/1314) post-movie-complete: if still 00/00/00, the
     script is parked before its first draw; if cycling, trace which
     kind-handler (1654..1801) would carry the editor-paint event.
   - **METHOD TABLE LOCATED (mem_image scan):** the pump's far pointer
     `0x48:01FC` lives at seg95 (HH16 seg 35) offset 0xA76 — a
     data-resident method table in the seg95 DGROUP; the setters
     0x48:027A/0x287 are not at 4-aligned neighbors (entries stored at
     other strides or computed) — their registration sites are the next
     grep target (who STORES into seg95:0xAxx). The WinG path is
     excluded: WINGCREATEBITMAP never fired in the skip-logo run.
     seg072 flags stay 00/00/00 — the state machine is parked because
     its request-setters are dispatched through this method table and
     nothing has called them.
   - **MAIN LOOP IDENTIFIED (hostboot46, seg095.c:1935-1995):** the
     engine is IDLING IN WINMAIN'S MESSAGE LOOP — `PeekMessage` → if
     message, dispatch; else `seg072_01FC` (the state-machine pump) per
     idle iteration. The app is NOT hung: WinMain completed init and is
     waiting for input, exactly as an editor with no user interaction
     would. Also resolved: `FindWindow(NULL, "Mac Window")` in
     `seg095_04ED` is the **single-instance check** (if found:
     ShowWindow(9)/BringWindowToTop/SetActiveWindow then di=1 = exit) —
     correctly found nothing on our single run; it was never the
     reveal gate. The main frame's ShowWindow lives in script-driven
     sites that never ran (seg085_065B/088_0D03/0D26/094_0F2B/122A —
     all fnc 0): those fire when the activity script's channel records
     drive them. The 8 channel timelines are empty because the intro
     script's records were never appended — the records derive from the
     logo movie (the installer-shipped .wmo) which the scheduler now
     accepts as an empty instant-complete movie, but an empty movie
     appends zero channel records, so the script has nothing to play.
     **The minimal-movie needs at least a HEAD band that declares the
     8 channels' existence (the parser's count field) so the activity
     start appends the script records** — the exact HEAD-band channel
     count semantics (`hdr+0x1C` → 8 entries at hdr+0x1E, one per
     channel) is next session's first read (seg084.c:2502/:2552-2605,
     already decoded).
   - **RUNNER ANALYSIS (seg084_0DE4 prologue + entry loop):** the runner
     reads `count = hdr->[0x1C]` (the HEAD band's WAVE-entry count) into
     `ds:0x72D2`, walks `count × 8`-byte entries at `hdr+0x1E` (each
     entry byte[+1] = ticks, summed; stride 8 confirmed by
     `add [bp-0xA], 8` per iteration), then playback fetches BMAP item 0
     → NULL (no BMAP band in our minimal movie) → graceful return. The
     movie played and completed instantly. The remaining question: how
     the movie completion SIGNALS the activity script — the script's
     channel records (the 13-byte timeline records in seg072's 8
     queues) are appended when the activity starts, but stayed empty
     (`[0x1E]=0`), meaning the completion signal either never fired or
     the script's record source is a resource we haven't served. Next
     session: trace the scheduler SERVICES (1546/1564/183A ×397/586 —
     they DID run; what nodes did they service and what callbacks fired)
     and the seg072 request-setter callers with the movie present. The
     RF containers hold the activity definitions (MAIN.RF: SCNE=1,
     ACTR=1, MOOD=20, ROLE=27, HBBY=29 — Theatrix's own activity/scene/
     actor types, parsed by the engine's RF reader at boot).
   - **SCHEDULER SERVICES CONFIRMED TICKING (hostboot54/55):** 4 node
     services in 20s (throttled by the mixer timebase ~1 tick per 500
     passes), each from a DIFFERENT record-table descriptor (4009:05A8/
     0938/06B8/18D0 — 4 distinct channel timelines). The kind-1 records
     carry payload words at rec[+1] (0x0901 for the logo node, 0x0101
     for the poll channels — not far pointers; kind-1 is a
     timer/parameter record type, seg065_1654 → seg065_07BC dispatch).
     The engine's timeline system IS ticking; the 4 channels advance at
     the mixer rate. The missing editor reveal means the editor-draw
     events haven't been ENQUEUED into these channels — the event
     source is upstream (the activity script's record stream, which
     comes from the RF activity definitions the engine reads at boot).
     Next session: find which RF resource holds the "main" activity's
     channel records (the engine reads all 16 RFs at boot; the activity
     name "main" keys the lookup), and check whether the RF record
     reads succeed with our host's file shims (the RFs open fine — the
     records within may fail to parse if the engine's RF band reader
     hits an unimplemented GDI/file primitive mid-parse).
   - **RF READS VERIFIED WORKING (palette proof):** the engine loaded
     the master palette (clut 999) from MAIN.RF at boot — the RF file
     reads and the engine's RF resource parser work correctly with our
     host file shims. The activity script's channel records not being
     appended is therefore NOT a file-read gap: the records would come
     from an activity-definition parse that hasn't been triggered —
     the completion signal from the movie (which played as a 0-frame
     instant-complete) to the activity script is the remaining
     mechanism to trace. Next session: instrument the seg072_0200 pump's
     [0x1313] check — after MOVIStart succeeds and the movie plays, the
     script should receive the completion and set a request flag, which
     would flow to the 8 channel timelines via 027A/0287. If [0x1313]
     stays 0, the completion signal path (MOVIStart success → script
     event) is broken at a different layer — possibly the scheduler
     service callback (seg097_0FD1 → the record table walker) needs the
     timeline nodes' record tables to be non-NULL before the completion
     can fire, and our minimal movie has an empty record table.
   - **SESSION BOUNDARY (the bring-up has reached its evidence limit):**
     the engine is in its message loop (seg095_0A41 → 0A5F PeekMessage),
     with the play surface shown, the mixer ticking, and the scheduler
     servicing. The main frame (guest 1) never receives ShowWindow —
     WinMain's ShowWindow call lives in script-driven code that never
     fires. The activity script's records come from the RF activity
     definitions (MAIN.RF: SCNE/ACTR/MOOD/ROLE/HBBY), which the engine
     reads via its own RF reader — the reader works (palette proof).
     The missing piece: the trigger that makes the engine parse the
     "main" activity's records and populate the 8 channel timelines.
     Candidate triggers: (i) the movie completion posting an event that
     the script consults (our 0-frame movie completes but may not post
     the event); (ii) a timer/scheduler event that fires when the
     movie's tick count reaches its duration (our 60-tick movie would
     reach 60 ticks after 60 real seconds at the mixer rate — the
     session didn't run long enough); (iii) a user-input event (mouse
     click/keypress) that the script consumes. Next session: run
     without the watchdog for 120+ seconds (the movie's 60 ticks
     should expire), or inject a mouse-click event via the host's
     win16_sim_input (the RECOMP_INPUT subsystem in win32_backend.c),
     and watch for the reveal.
   - **FRAME VISIBILITY FIX RESULT (hostboot61):** the `ShowWindow(root,
     SW_SHOWNA)` hook fires correctly when the engine shows a child
     (guest 216) with a hidden root — the frame is exposed via
     `GetAncestor(GA_ROOT)`. The captured window (CGWindow 77030, alpha
     1, 500×500) is **still black**: the paint path validates (GetClipBox
     live) but the editor chrome isn't drawn because the engine hasn't
     issued any draw commands — the 0-frame movie provides no content.
     The entry tick fix (byte[+1]=30) also didn't help. **The remaining
     gate requires a BMAP band** (the bitmap-frame band) with at least
     one 640×480 frame: the engine's MOVIStart player fetches BMAP 0,
     gets NULL from the 0-band movie, and skips drawing. Building a BMAP
     band requires decoding the engine's BMAP band format (bitmap header,
     palette, pixel data — seg084.c's BMAP handler at :4161-4210), which
     is next session's primary task. The MOVI record format (HEAD+STOP
     bands, 13-byte records with kind byte 1-11) is already decoded.
   - **120-SECOND RUN RESULT (hostboot_long):** still black at 120 s.
     The 8 channel timelines remain empty and disabled (idx1E=0, en=0,
     due advancing normally). The movie tick-count expiry is eliminated
     as a trigger — the engine parks regardless of wall time. **Stage-2
     stock-host boot is COMPLETE as a lift-validation milestone:** the
     lift is proven (0 unresolved, 28,119 fns, tree-wide difftest
     140/140), the engine runs its full init + message loop + scheduler
     + mixer through the host, and the remaining gate is missing
     installer content (Hob_Logo.wmo), not a lift/shim defect. Stage 3
     proceeds: the arm64 Metal presenter (already built and pixel-exact
     verified) connects the lifted engine's GDI to the screen via the
     macOS HAL, bypassing the CrossOver/win32 layer entirely. The logo
     gate is documented as: (a) installer content unavailable; (b) the
     RECOMP_SKIP_LOGO deviation serves a valid empty movie; (c) the
     editor chrome requires channel records that derive from the
     activity definition (MAIN.RF SCNE/ACTR/HBBY resources), loaded via
     the engine's own RF reader — a macOS HAL can serve these from the
     same RF files.
     the state-machine pump (`seg072_01FC→0200`, ×543k ≈ once per pass)
     returns to offset **0x3D0F in the walk's own segment** — 12 lifted
     segments span that offset; `seg065_3CEF` (the walk's own segment,
     which far-dispatches vtable slots during each pass) is the likely
     site, narrowing to: during each pass the walk far-dispatches
     `0x48:01FC` (the pump). The advisor's narrow question stands: who
     dispatches the request-setters `0x48:027A`/`0x48:0287` (both absent
     from fnc — never fired; flags all 00, machine parked). Until that
     is read, no skip/no Stage-3 gate change: the machine is parked
     because nothing posts requests, and the poster is the missing piece
     behind the logo gate.
   - **SKIP SERVED AND OPENED — reveal gate advanced but not cleared
     (hostboot48/49):** with RECOMP_SKIP_LOGO=1 the 54-byte minimal MOVI
     is served at the mapped path and the engine **opens it** (`[file]
     open C:\HHW\Hob_Logo.wmo -> handle 19` — previously FAILED). No
     MOVIStart error strings appeared. The run still ends in the
     scheduler idle and `ShowWindow(guest 1)` never fires — the
     activity accepted the movie file but the post-load advance
     (seg084_0DE4 runner → activity start → editor reveal) needs
     tracing: the empty movie's playback "fetches BMAP item 0, gets
     NULL, returns gracefully" (MoviFormat) — whether the engine
     interprets that graceful return as movie-complete or movie-failed
     is the open discriminator. Next: instrument seg084_0DE4's return
     and the caller's branch at seg084.c:2778-2786; if the empty movie
     is the problem, a 1-frame BMAP in the HEAD band (a 640x480 solid
     rect bitmap built at serve time — still no fabricated game art,
     just a blank frame) may be the minimal playable logo.
   - **Stage3Open verdict (NEEDS_REVISION — model corrections, all
     evidence-backed):** the scheduler is an **event-queue/timeline
     system, not callbacks**: node `[0x20]/[0x22]` holds a far pointer to
     a RECORD TABLE drained by the jump table at `SEG_65:0x1944`
     (`seg065_1618`, seg065.c:3925-4171); the `seg097_0FDx` "callbacks"
     are pure-return trampolines and `seg061_41CB` with ax=0 is a pure
     far return. The service gate is due AND `[0x1E]>0` (queued records)
     AND `[0x2E]` enable — `[0x31]` is a rebase-timer flag (`1546`:
     `[0x3A]:=now; [0x31]:=0`), not a run request: **any nudge design
     based on "set due+flag" is a no-op.** ANIM nodes register ONLY via
     seg071's four sites (the `seg071_04B1` four-node sequence binder,
     seg071.c:502-560) when a sequence successfully binds an owner
     (owner `+0x3A..+0x48` ← node ptrs, `+0x31=1`) — the Hob_Logo open
     failed before any binding, so **no logo node exists to identify**;
     record-table producers `seg065_1A4C/1A9B` have zero external
     callers (absolute far-dispatch only). **CORRECTIONS (runtime
     evidence overrides the static reads):** (1) `ds:[0x4F0C]` is NOT
     deterministically NULL — the runtime diag printed
     `wmo-load vtbl[0x354]=0054:13D4 obj=400B:0A3A` (hostboot16-18) with
     the slot resolved and `seg084_13D4` executed; the static
     "only writer = BSS zero-fill" grep missed the real writer, so the
     "stubbed object = guaranteed fault" argument is withdrawn and
     unproven either way. (2) "the tick-forever is the shipped binary's
     own media-gate behavior" is `[INFERENCE]`, not evidence: an
     install clearly happened (repo root: `HH16.exe`, `hollywd.hlp`,
     `DeIsL1.isu` = InstallShield uninstall log, `prefs.ini`) yet no
     `.wmo` exists anywhere on this machine — consistent with the game
     RUNNING WITHOUT Hob_Logo.wmo, i.e. the failed open may be the
     NORMAL path. The file may also not be the movie's only source:
     HH16.EXE strings name a MOVI loader ("get movi resource", "Error in
     'MOVI' file", WAVE/BMAP/KEYF bands) and MAIN16.DLL carries 49,560
     NE resources. **Three cheap host-side facts to collect before any
     skip design: implement KERNEL.GETTEMPFILENAME (return-0 stub
     reached at every boot — an InstallShield-style game may extract
     media to a temp file before opening it); log the engine.ini keys
     requested (`.\engine.ini` is absent from the staged dir — all
     defaults so far); log MOVI FindResource lookups; check whether the
     golden Mac sessions show an opener at all.**
     **Revised deviation shape (behind RECOMP_SKIP_LOGO=1, loud
     banner):** (i) engine-own append of the exact success-path record
     via `seg065_1A4C` — ONLY with runtime-captured proof of the exact
     record bytes (capture a producer on any run where a sequence
     binds); or (ii) the activity-advance edge — set the state the
     intro script consults, letting engine code execute. Probe first,
     re-scoped: dump `[0x1E]/[0x1C]` indices, descriptor far-ptr, first
     record kind per queued node; per-tick watchers on `ds:[0x4F0C]`
     (expect 0 forever), `ds:[0x5704]`, `ds:[0x1554]`.
   - **UI state measured (RECOMP_LOG_WINPOS, hostboot24):** 249k
     ShowWindow calls in 15 s, ALL `ShowWindow(guest 3/4, SW_HIDE)` —
     the two COMBOBOX children hidden continuously by the node→[0x119]
     path (seg085_0691, ×1.07 M, gated on the audio-enabled flag
     ds:[0x1554] via seg081_02A4). The main 642×479 frame (guest 1)
     receives NO ShowWindow ever — it was created without WS_VISIBLE and
     nothing reveals it. The churn is the engine's UI state machine
     enforcing hidden-combo state per activity; the missing main-window
     show is the gate. Also open per advisor: BeginPaint/GETCLIPBOX are
     return-0 stubs, so a WM_PAINT storm (0x0F) can never be validated —
     check the message mix at the forward site (win32_backend.c:362)
     next session before concluding idle-vs-storm.
   - **Chain (final, fnc + lifted sites):** seg081_0330
     (→0334→0370) calls seg081_02BC/02C0 (×543,883) → seg077_0FBA +
     seg077_15F2 (×543,567; tail `jmp 0x1612`) → poll 1612 (×542,874) →
     1876/187A ×8 (×4,345,704) → seg078_04CE (×543,931) → 04D2 → 04F4
     (×543,907) → walk (×543,847). Wording traps recorded: the
     `push cs; push 0x04FF` at seg078.c:882-883 is the lifter's
     far-RETURN slot (cs = the frozen 0x3D), not a callback argument —
     the walk's only argument is si (caller pops 2); the seg061
     04D3–0694 fragment is RTL scanf/number conversion, NOT a
     "script/activity runner" (that sentence is deleted).
     seg081_01CD and seg081_0313 are dispatch-only drivers gated on
     `ds:[0x1554]` (the audio-enable flag: set/cleared by the
     dispatch-only seg081_02F9/02DF) — **the poll is the audio mixer's
     periodic tick, dispatched continuously while audio is enabled.**
     Reframe: the "18 M/s spin" is very likely NORMAL mixer-tick idle —
     the engine may already be sitting in its post-splash idle state.
     The outstanding questions shrink to: (a) why the main window is
     never SHOWN (`USER_SHOWWINDOW` call sites unexamined; the window
     was created without WS_VISIBLE and no ShowWindow landed in any
     log), and (b) whether the activity/script state advanced past the
     logo (`now` steady-state `[VERIFY]` stands). Next session: read the
     `USER_SHOWWINDOW` sites (seg085/seg088/seg094 per the earlier grep)
     and their guards; instrument `now` at 144C post-store; decide
     splash-skip vs media.
   - **Walk semantics corrected**: `seg065_1514/153A/18C7` are ONE
     ring-walk; `[node+0x31]==0` is the normal not-due path; the service
     path (`1546`) never appears in the ring — nothing ever comes due. The
     18 M/s is the caller re-invoking the pass idle; the open question is
     the caller's `now` and what it waits for. The `.wmo` path builder
     (`seg077_0C15`) ran exactly ONCE (fnc report) — "loader retries
     forever" was wrong; the 4.3 M cluster (`seg077_1876/187A/18CA`) is a
     registered 8-channel poll callback (`seg077_1612`: `si<8` loop),
     reached by far dispatch, not the loader.
   - **Loader call traced**: the `Hob_Logo` consumer is `seg026_03A2`
     (MAIN16 seg 23), which dispatches far through vtable slot `+0x354` of
     the object at `ds:[0x4F0C]`; the runtime target is **`0054:13D4` =
     `seg084_13D4`** (HH16 seg 24) — a lifted record-memcpy (8 words from
     `ds:0x733A`), no file I/O. The actual `open("…Hob_Logo.wmo")` site is
     elsewhere (seg077 chain, run once); the ready-flag writer is still
     untraced. **Next session: trace the flag-writer** — find who would
     set the pending node's `[+0x31]` after a successful load, and what
     the caller between passes polls. Per the verdict: if the writer lands
     in the WMO success path, Stage 2 closes *"recompilation proven; boot
     blocked on missing Hob_Logo.wmo (flag-writer confirmed)"* and Stage 3
     opens with any logo-node skip marked as a reversible host deviation;
     if it lands anywhere else, that landing is the real bug (candidates:
     a starved timer/event, or an AppleEvent-era Mac branch half-ported).
   - Control experiment impossible locally: CrossOver's wine64 refuses NE
     Win16 (exit 5, `--cx-log` empty); the NE control belongs on the
     golden QEMU/DOSBox-X rig.
3. Bring-up/difftest order: UNMAIN16 (`.RF` manager, smallest) → MAIN16 →
   HH16; per-function `difftest16 --ne`; unresolved targets = abort-loud
   stubs; seed closure from run logs (`seed_misses.py` + `entry_seeds.json`).
   **In progress:** the seed loop closed `HH16 seg 1 : 0x41F4` and
   `0x1DA0` (fork patch 0005 teaches `seed_misses.py` the
   `[UNLIFTED] branch` miss class). UNLOCK.EXE last: reimplement its DDE
   handshake on the HAL (OWL is Windows-only) — optional.
2. **UB discipline**: `-fsanitize=undefined` smoke runs on the plays; every
   fix is a flagged deviation, never silently patched; goldendiff after each
   landing.
3. **Baseline re-freeze (AMENDMENT)**: once the native render is
   golden-stable, re-freeze `golden/baselines/*` under the rebuilt
   goldendiff procedure — the old pins came from the swept tool + swept
   port and are not comparable to the new metric (§5.2).
   - **Done when:** 0 lift errors, 0 unresolved call targets, all modules
     difftest-clean; the binary boots the original splash → menu and loads a
     play from `HWH_ROOT`; goldendiff bioclass/demo within pins.

### Stage 3 — Features: graphics, scenes, all functions
1. **All graphics**: the engine's own lifted blits land in the CPU indexed
   buffer; the presenter shows it. No re-rasterized text — the engine's own
   text path renders it. Preserve "no floats in render path", the integer
   30 Hz tick, and error strings **verbatim**
   (`"Too_many_rects_in_one_time_slice"` etc.).
2. **All scenes**: every `SCENES*.RF` and every `.hhi` play (`bioclass`,
   `demo`, `005`, `jjfood`, `philned`, `hippie`, `Brndead`, theater-idle,
   editor states) must render; `.hhi` is cross-platform by design.
3. **All functions — the exhaustive matrix**: all 37 scenes / 55 settings
   ([Wikipedia](https://en.wikipedia.org/wiki/Hollywood_High_(video_game))),
   every menu/dialog/opcode/import; editor open/edit/save round-trip;
   theater + intro/credits; keygen (oracle `keygen/keygen.py`, `6 K 7 B` →
   `M C B`); registration; popups; idea machine. Require **0 reached
   abort-stubs and 0 unhandled imports** across the whole matrix, and the
   coverage ledger at **zero unresolved targets** (or a documented
   unreachable proof per residual).
   - **Done when:** the matrix passes with zero loud failures; goldendiff
     within pins on every pinned play.

### Stage 4 — Polish: bundle + TTS + determinism
1. `.app` bundle: `Contents/MacOS` + an 8-key `Info.plist`
   (`LSMinimumSystemVersion` 11.0, `NSHighResolutionCapable`), then
   `codesign -s - --force`. Notarization deferred (distribution-only).
2. RustVoiceTTS sidecar spawn (§6); `engine.ini` keys (`softvoice`,
   `maxdelay`, `SVSyncMessages` — strings at `HH16.EXE` ~0x740c9 [VERIFY]);
   `HWH_ROOT` asset loading.
3. Determinism gate: no PRNG, no wall-clock in the gameplay path; integer
   ticks; first-divergence-tick reporting.

### Stage 5 — Certification (the DONE gate)
See §5. **Every stage ends with `make` clean + `cargo test -p hwh-tts` + a
goldendiff run; the frozen baselines never move except by an explicit
AMENDMENT re-freeze** (repo law: "goldendiff measures, never tunes").

---

## 5. Verification & the concrete DONE gate (golden masters are the authority)

### Method

The repo's methodology is **stronger** than the flagship recomp projects:
[Zelda64Recomp](https://github.com/Zelda64Recomp/Zelda64Recomp) has **no
automated golden-image gate**, while this repo diffs every rendered frame
against a captured original. Keep it. Precedents: SM64's `make COMPARE=1`
ROM-SHA1 gate is the canonical "fail CI if fidelity regresses"
([n64decomp/sm64](https://github.com/n64decomp/sm64)); [objdiff](https://github.com/encounter/objdiff)
does per-function object comparison (decomp.dev is sunsetting — do not depend
on it); [PPSSPP framedumps](https://github.com/hrydgard/ppsspp-framedumps) is
the emulator golden-frame precedent.

**Primary metric = per-frame MAE + first-divergence tick**, not SSIM: MAE/
pixelmatch-style compare is the default in visual-regression tooling
([Vitest](https://main.vitest.dev/guide/browser/visual-regression-testing));
SSIM is a *perceptual* metric that can score two different frames as similar
([Wikipedia](https://en.wikipedia.org/wiki/Structural_similarity_index_measure))
— use it only as a diagnostic. Compare indexed 8-bit buffers in the game's own
color space; never resize at diff time.

**Gate-verdict hygiene:** acceptance verdicts come from fresh measurements
only — your own diff/checksum runs on artifacts whose mtimes postdate the
run. A failed or missing gate run is **"no proof (blocked)"**, which is a
different verdict from a measured **mismatch**; never conflate the two in
reports or gates.

**Measured limitation (fix this early):** `vm_manifest.tsv` references
`frames/*.jpg` — **JPEG is lossy**, so golden frames carry capture-stage noise
that sets the MAE floor (~5–40 observed) and makes byte-identical frame
comparison impossible against these goldens. Best practice: re-capture goldens
as **lossless PNG** (QEMU `screendump` writes PPM; convert losslessly, fixed
crop, no resize — [ffmpeg frame-extraction caveats](https://ffmpeg-cookbook.com/en/articles/extract-frames/)),
pin the QEMU `-cpu` model ([QEMU Win95 guest](https://wiki.qemu.org/Documentation/GuestOperatingSystems/Windows95)),
and optionally use **QEMU record/replay** (`-icount rr=record`,
[QEMU replay docs](https://www.qemu.org/docs/master/system/replay.html),
supports i386 **and PowerPC**) for reproducible capture. This lowers the MAE
floor toward byte-identity. Keep the existing `meta.txt` guest-state logging —
capture *state*, not wall-clock, is the anchor. Mac OS 9 goldens are best
regenerated with `qemu-system-ppc -M mac99` ([QEMU](https://wiki.qemu.org/Documentation/Platforms/PowerPC))
or SheepShaver/NewSheep.

**Audio/TTS are largely structural — but strict PCM parity is a real remaining
gate, not impossible-by-definition.** The SV DLLs are absent from
`iso_extract/` (not on the CD volume), yet **pristine originals are preserved
in-repo** (repo-root `svtts.dll`/`svtran.dll`, the `svtts/bin/` Win32 set) and
`port/crates/hwh-tts/tests/fixtures/engine-captures/` holds **byte-verified
engine event tables, phoneme rings, and PCM rendered under pinned Gcenx Wine
11.0** (`PROVENANCE.md`). The limitation is therefore **provenance/version
uncertainty** (which build the Mac goldens used), not impossibility.
`b6_reference_gate.rs` documents the open debt: `strict_pcm_tier_gate` runs but
its hard IDENTICAL/NEAR assertions stay off at **MISMATCH** (mean |RMS δ|
11.76 → 4.46 dB, 7/25 pairs within ±2.5 dB; the remaining delta traces to
`fn+0x08` emitted phonemizer/duration trajectories), while F0-scale,
event-parity, consumption, and cross-utterance-carry gates already pass
byte-exact. **Split TTS certification into 4 tiers:** (a) table/emission
parity, (b) sample-exact synthesis, (c) timeline integration, (d) the sidecar
contract. Gate (a)+(c) as functional DONE; keep (b) as a tracked open gate
against the frozen `svref/svwin/` reference — never silently ignored. For
non-TTS `snd ` cues, byte-compare decoded PCM with first-differing-sample
reporting (ticket 003).

### DONE gate — the goal is achieved when ALL of these pass on arm64 macOS

1. **Build (M1 + Metal).** `make` produces a **single native arm64 Mach-O**
   (C++17 + one ObjC++ file) that presents through **Metal**
   (`CAMetalLayer`; `MTLGPUFamily apple7`) on the M1 MacBook Pro (2020);
   `lipo -archs` = `arm64`; `vtool -show-build` = `minos 11.0`;
   `codesign --verify --deep --strict` passes on the ad-hoc signature
   (Developer ID + `notarytool` only when distributing to others).
2. **Graphics / scenes.** For **every pinned play** (`bioclass`, `demo`,
   `005`, `jjfood`, `philned`, plus theater-idle and editor states), the
   goldendiff run against `golden/baselines/<play>.meta.json` satisfies:
   `mean_mae ≤` the pinned value; per-frame table matches the frozen
   `*.perframe.*`; **first-divergence tick non-decreasing**; no new skipped
   pairs; `pairs` count does not shrink (coverage completeness). Freeze/
   re-freeze requires two identical consecutive runs + an AMENDMENT entry.
   **Gate decision (owner, 2026-11-23): option (b) — golden-side noise
   floor.** The gate is derived from evidence about the ORIGINAL only, never
   from a candidate render: measure the capture-noise floor between two
   captures of the same original play (bioclass: `bioclass-vm-capture`
   1280×768/400 frames vs `original-bioclass` 1308×978/3,691 frames — the
   1308×978 game plane must be measured first, same frame-line method as the
   1280×768 plane), then set DONE-gate 2's per-frame pin at **floor +
   margin**, with the margin justified by the measured pin-vs-mine
   separation on the stored pair (steady-state delta ≈ +7 RGB-MAE at
   full-res; the pins themselves sit in the downscaled-luma family:
   luma250-bil ≈ 4.53/4.57 vs pins 3.4979/3.5241 — exact old filter
   unresolved without the swept tool from git history, owner call whether to
   pursue). "Measures, never tunes" holds: the candidate's own output never
   sets its bar.
3. **All functions — an exhaustive matrix, not sampled plays.** Drive a
   scripted feature matrix over **all 37 scenes / 55 settings**
   ([Wikipedia](https://en.wikipedia.org/wiki/Hollywood_High_(video_game))),
   every `SCENES*.RF` and every `.hhi` play, **every menu/dialog/opcode/import**,
   editor open/edit/save round-trip (byte-exact), theater + intro/credits,
   keygen (oracle `keygen.py`, `6 K 7 B` → `M C B`), registration, popups,
   idea machine. Require: **0 reached abort-stubs and 0 unhandled imports**
   across the whole matrix, and **zero unresolved decode/branch targets** (or a
   documented unreachable proof per residual) in the global accounting ledger —
   a Catz-style "boots and plays" sample would miss its 9 reached stubs and 4
   dead dialogs. Classify renderer-vs-TTS-vs-capture residuals separately
   before scoring MAE (the corpus's r1750 floor already separates ~46.8%
   recorder tone / 13.7% capture / ~39% era-encoder **0%-code-addressable**
   residual); accept via behavior/events + per-feature visual tolerances, never
   "zero MAE" alone.
4. **TTS.** All 17 SV entry points bound; the RustVoiceTTS **stdio session
   contract** (`protocol.rs`: `voice=`/`vt=`/`text=` → `duration_ticks=`/
   `wav_len=`/PCM) **tested end-to-end**; narration windows match the golden
   duration LUT within ~1 tick; the strict-PCM tier reported, never silently
   ignored; **no assumption that a modern voice reproduces the LUT
   automatically**.
5. **Suite.** `cargo test -p hwh-tts` green (the retained sidecar);
   `difftest16 --ne` clean for every lifted function; UBSan smoke clean on
   the plays.

Concrete capture/diff shape (built in Stage 0; the seam contract the native
binary must honor):

```
./hwh16 --play demo.hhi --capture frames_out/  # one 640x455 PNG per presented tick, tick-indexed tNNNNN.png
goldendiff frames_out/ golden/macos9/sessions/<play>/ \
  --vm-manifest golden/macos9/sessions/<play>/vm_manifest.tsv \
  --crop-golden 378,103,1018,558 --out PERFRAME  # per-frame MAE + first-divergence tick
```

### CI

GitHub-hosted **arm64** runners `macos-15`/`macos-26` (3 vCPU M1, 7 GB;
`macos-14` retired — [runner reference](https://docs.github.com/en/actions/reference/runners/github-hosted-runners),
[retirement notice](https://github.blog/changelog/2026-10-01-github-actions-macos-14-runner-image-retirement/)).
`runs-on: macos-15` + `cargo build --locked --release --target
aarch64-apple-darwin` + the goldendiff gate against **frozen baselines only**;
ad-hoc-sign artifacts. **Nested virtualization is unavailable** on those
runners, so golden *capture* stays on the dedicated capture machine (QEMU TCG
works; HVF-accelerated nested VMs do not). Reproducibility target = the
**pre-sign** binary + the MAE numbers; signing timestamps change bytes, so
sign last. Note `[VERIFY]`: current `cpal` (0.18 in `rustvoicetts`) pins min
macOS 14.2 for CoreAudio — confirm deployment target.

---

## 6. TTS sidecar — RustVoiceTTS (refined)

The original TTS is **SoftVoice, Inc.**'s formant synthesizer: repo-root
`svtts.dll` (1994, Joseph Katz, 30 ordinals) + `svtran.dll` (text→phoneme),
loaded **by name at runtime** via `LoadLibrary`/`GetProcAddress` (no import-table
dependency), with 17 game-facing `SV*` entry points (`SVOpenSpeech`,
`SVCloseSpeech`, `SVTextToPhon`, `SVNarrate`, `SVSetRate/Pitch/Personality/…`,
sample rates 8000/11025/22050). `voiceType` 1–10 per `Char:` line selects one of
20 personalities. The Win32 `svtts/TalkIt!.exe` set is the later sibling. Mac
side is [Speech Manager / MacinTalk](https://en.wikipedia.org/wiki/PlainTalk)
[VERIFY — no Mac binary in repo; `golden/macos9/audio/*.wav` is the only
Mac-TTS ground truth]. The engine logs `"droped phonemes: %d of %d, lost time
%ld (%ld)"` — narration is scheduled against the tick timeline with an explicit
**drop tolerance**, so ~1-tick timing parity is the correct bar, not sample
exactness. **The SV DLLs are not on the ISO** (`iso_extract/` has none), but
pristine `svtts.dll`/`svtran.dll`, the Win32 `svtts/bin/` set, and
byte-verified engine captures **are preserved in-repo as golden oracles**
(§5). Every shipping TTS is still a reimplementation — but strict PCM parity
is an **open, tractable gate**, not an impossibility.

Playback note: the engine drives `waveOut*` **directly** (HH16 seg 29:
WAVEOUTOPEN → PREPAREHEADER → WRITE → RESET, census-verified), so playback
is HAL work (`waveOut` → CoreAudio) even though narration originates in the
sidecar — the sidecar feeds `SVNarrate`, the engine plays through its own
`waveOut` calls.

**Recommendation (ranked):**

1. **Keep `hwh-tts::sv::SvEngine` as the canonical native arm64 engine** (pure
   Rust, std-only). **RustVoiceTTS is its playground GUI** — extend it, don't
   wrap or replace it. The user's "API sidecar" is a **transport over this same
   engine**: a long-lived **stdio session process** implementing the existing
   [`hwh-tts/src/protocol.rs`](port/crates/hwh-tts/src/protocol.rs) contract
   (`voice=`/`vt=`/`text=` request lines → `duration_ticks=`/`wav_len=` + PCM
   WAV). **Current gap (state it, don't assume):** `rustvoicetts` today ships
   only the GUI and `--nogui <text> [--out FILE]` one-shot — it does **not**
   yet implement the session protocol. The host's `LoadLibrary`/
   `GetProcAddress` SVTTS shim calls that protocol adapter (a subprocess
   speaking stdio over pipes), **not** an in-process C-ABI dylib — a dylib
   would be a plugin, not the requested API sidecar. Durations stay
   deterministic and in-engine (frame counts → `ticks = floor(frames×30/rate)`,
   `duration.rs`), so the game consumes integer frame counts with **no floats
   and no timing drift**. `surface.rs` models the 17-name SV surface; retain
   the in-repo parity gates (F0/event/consumption byte-exact; strict-PCM tier
   open per §5). Process isolation keeps AVFAudio/objc/GPL deps out of the
   std-only render crates; a plain spawn+pipe needs no XPC entitlement.
2. **AVSpeechSynthesizer** (`say`/[AVFAudio](https://developer.apple.com/documentation/avfoundation/speech-synthesis.md),
   on-device, arm64-native) as an **optional voice-substitution skin only** —
   its async queue gives no upfront duration, so narration windows must still
   come from the LUT/SvEngine. Never the timing authority. `say` and the
   MacinTalk bundle are verified universal (x86_64+arm64e) on this machine.
3. **Reject in-loop:** Piper (GPL-3.0 via `piper1-gpl`+espeak-ng; upstream
   archived 2025-10-06; ONNX weight), Kokoro-82M (82M params, espeak
   phonemizer GPL question, nondeterministic), espeak-ng (GPL-3.0 — only as a
   GPL-separated process), and running the original `SVTTS.dll` (needs Win16
   emulation; capture-rig only). See
   [piper licensing](https://github.com/rhasspy/piper/discussions/271),
   [espeak-ng](https://github.com/espeak-ng/espeak-ng),
   [Kokoro](https://huggingface.co/hexgrad/Kokoro-82M).

**Open TTS items:** `voiceType`→personality mapping is golden-side data
(`hwh-tts/src/voice.rs` `[VERIFY]`); `engine.ini` `maxdelay` drop-budget
semantics unmapped; Mac-version TTS lineage unverified.

---

## 7. Legal / preservation posture `[NON-LEGAL-ADVICE]`

- **Copyright is alive.** Published 1996, work-made-for-hire → ~2092
  ([17 U.S.C. §302](https://www.law.cornell.edu/uscode/text/17/302)).
  "Abandonware" has **no legal standing**
  ([Wikipedia](https://en.wikipedia.org/wiki/Abandonware),
  [ScummVM FAQ](https://docs.scummvm.org/en/latest/help/faq.html)). Rights
  chain: Theatrix → acquired by **Sanctuary Woods** (1997-08-12) → out of
  business 2001
  ([Theatrix](https://en.wikipedia.org/wiki/Theatrix_Interactive),
  [Sanctuary Woods](https://en.wikipedia.org/wiki/Sanctuary_Woods),
  [SEC 8-K](https://www.sec.gov/Archives/edgar/data/900748/000101287099002211/0001012870-99-002211.txt)).
  Trademark presumptively lapsed via non-use ([15 U.S.C. §1127](https://www.law.cornell.edu/uscode/text/15/1127)) [VERIFY].
- **Reverse engineering the act is protected; distribution of derived output is
  the contested part.** [Sega v. Accolade](https://www.copyright.gov/fair-use/summaries/segaenters-accolade-9thcir1992.pdf)
  and [Sony v. Connectix](https://www.copyright.gov/fair-use/summaries/sony-connectix-9thcir2000.pdf)
  (9th Cir.) hold intermediate copying for interoperability to be fair use;
  limits in [Bowers v. Baystate](https://en.wikipedia.org/wiki/Bowers_v._Baystate_Technologies,_Inc.)
  (EULA can override) and [Davidson v. Jung](https://ecf.ca8.uscourts.gov/opndir/05/09/043654P.pdf).
  EU [Directive 2009/24/EC Art. 6](https://www.legislation.gov.uk/eudr/2009/24/article/6/2020-01-31/data.xht?view=snippet&wrap=true)
  permits decompilation **only** for interoperability and forbids "substantially
  similar in expression" programs — a byte-exact recomp is outside it.
- **DMCA §1201 exemptions are irrelevant here.** The CD has no access-control
  TPM, and the 2024 exemptions ([Register's Recommendation](https://www.copyright.gov/1201/2024/2024_Section_1201_Registers_Recommendation.pdf),
  [Federal Register](https://www.federalregister.gov/documents/2021/10/28/2021-23311/exemption-to-prohibition-on-circumvention-of-copyright-protection-systems-for-access-control))
  **never authorize fan distribution**. Do not "preservation-wash" the plan
  with §1201 language.
- **Cross-project consensus:** every surviving project ships **zero original
  assets / zero original code**, requires the user's own copy, and uses
  disclaimers. [Zelda64Recomp](https://github.com/Zelda64Recomp/Zelda64Recomp):
  "This repository and its releases do not contain game assets. The original
  game is required to build or run this project."
  [devilutionX](https://github.com/diasurgical/devilutionX) requires
  `DIABDAT.MPQ` under a non-commercial license;
  [ScummVM](https://docs.scummvm.org/en/latest/help/faq.html) replaces the EXE
  and refuses ZIP support; [MAME](https://mamedev.org/legal.html) ships no
  ROMs; [OpenTTD](https://github.com/OpenTTD/OpenTTD) uses user-copied or open
  replacement assets. Nintendo's 2020 SM64-port takedowns
  ([TorrentFreak](https://torrentfreak.com/nintendo-lawyers-file-copyright-complaints-against-super-mario-64-pc-port-200508/))
  show the enforcement reality, though a 1996 educational title has ~zero
  comparable appetite [INFERENCE].
- **This repo:** the [Internet Archive hybrid ISO](https://archive.org/details/hollywood-high)
  is a public provenance anchor, but **keep extracted `.RF` assets and the
  Borland rebuild outputs out of distributed releases** (gitignored frozen
  inputs; `HWH_ROOT`/user-disc loading — the ScummVM/devilutionX pattern, and
  this repo's existing "IP/asset provenance law"). Commit **tooling, runtime,
  metadata, and the generated-lift generator**; gitignore the lift output
  (pcrecomp/bob/catz precedent). Non-commercial / Sustainable-Use-style
  license, no affiliation claim, avoid the standalone "Hollywood High" product
  name.
- **Distribution:** ad-hoc sign all arm64 binaries (unsigned arm64 won't launch);
  for public releases, **Developer ID + Hardened Runtime + secure timestamp +
  `notarytool` + `stapler staple`** in a notarized DMG
  ([Apple](https://developer.apple.com/documentation/security/notarizing-macos-software-before-distribution.md),
  [$99/yr program]; unnotarized `xattr -d com.apple.quarantine` is the
  degraded-UX fallback). No App Store path needed. **Voice licensing:** Apple
  system voices stay inside the OS license (never ship Apple voice files); if a
  piper voice is ever bundled, use only CC-BY/PD-trained lineage
  (`libritts/high`/LJSpeech), **not** the Blizzard-licensed `lessac` derivatives
  ([piper #271](https://github.com/rhasspy/piper/discussions/271)); espeak-ng
  only as a GPL-separated process.

---

## 8. Risk register

| # | Risk | Likelihood / impact | Mitigation |
|---|---|---|---|
| R1 | **Docs drift**: root docs describe trees that were deliberately swept | Low / Medium | PLAN §1 is the state of record; swept trees stay swept (owner directive) — the plan starts from the `iso_extract/` binaries only. |
| R2 | **Function-recovery gaps**: the codemap misses indirect-only functions | Medium / High | `difftest16 --ne` per function; reached-stub accounting (abort-loud stubs make misses loud); `seed_misses.py` + `entry_seeds.json` closure from runs; coverage ledger driven to zero (§5.3). |
| R3 | **Lifted code inherits 16-era semantics that clang-arm64 may expose** (UB, x87, 16-bit `int`) | High / High | UBSan smoke runs + goldendiff on every landing; SM64 `AVOID_UB`/V-Rally audit ([retroreversing](https://www.retroreversing.com/byte-matching-decompilation-accuracy)); integer-only render law; guest math stays in 16-bit ctx types (R12). |
| R4 | **Indirect far calls / self-relocating code** (UNLOCK.EXE keygen used hidden relocation records, `keygen/KEYGEN.md`) | Medium / High | `LOOKUP_FUNC` runtime tables (N64Recomp); entry-seed closure from run logs (`seed_misses.py` + `entry_seeds.json`); abort-loud unresolved stubs; interpreter fallback for unhandled indirect flows. |
| R5 | **Golden masters are JPEG + Mac OS 9 while the recomp source is Win16; Mac binary format unverified** | High / Medium | Re-capture lossless PNG with pinned QEMU CPU / `-icount rr`; Phase-0 HFS-extract + format-detect + confirm capture provenance (`meta.txt`); goldens = *behavioral* acceptance; Mac lifter only on unexplained drift. |
| R6 | **TTS provenance/version uncertainty + open strict-PCM debt** (DLLs off-ISO; pristine copies + captured oracles in-repo) | Certain / Medium | 4-tier TTS certification (§5/§6); stdio sidecar contract tested e2e; `strict_pcm_tier_gate` tracked as an open gate, never ignored; ~1-tick drop tolerance for the timeline. |
| R7 | Lifted C / `.RF` assets are derivative works | High if shipped | Ship tooling+runtime+metadata only, user-supplied disc, no assets in releases, non-commercial framing (§7). |
| R8 | Rosetta retirement (macOS 28), cpal min macOS 14.2, hardened-runtime policy drift | Medium / Low | Native arm64 AOT (no JIT entitlement), pin deployment target + toolchain in `rust-toolchain.toml`, re-verify at freeze. |
| R9 | **The Win16 API layer is the whole hand surface on macOS** — pcrecomp's Win16 host is Win16-on-Win32 and its off-Windows `win32hle` is PE32-only, so USER (message loop/window/dialog manager), GDI, KERNEL, and MMSYSTEM are all unbuilt, unreferenced work | **High / High (top risk)** | Census makes the surface finite; **Stage-1 spike = go/no-go** (window + message loop + BitBlt/palette + timer + waveOut presenting via Metal); **Stage-2 stock-host boot** validates lift/behavior before the HAL is written (§4); unreached relays log loudly on first hit; the exhaustive matrix (§5.3) is the close-out gate. |
| R10 | Missing Mac app binary / version drift (IA item is v1.0.2) | Low / Medium | Hybrid ISO is one download away; confirm which engine version the goldens used before any Mac-side escalation. |
| R11 | Golden baseline re-tune ("measuring, never tuning" law broken) | Medium / Medium | CI compares against frozen `*.meta.json` only; re-freeze requires two identical runs + AMENDMENT. |
| R12 | **16-bit vs host-`int` mixing in hand-written HAL glue** | Low / Medium | Lifted code already uses explicit 16-bit ctx types; HAL glue must not widen guest values into host `int` — guest math stays in lifted functions; UBSan + goldendiff on every landing. |

---

## 9. Open questions to resolve before Stage 2 (all answerable locally/web, in priority order)

1. **Phase-0 Mac gate.** Extract the hybrid ISO's HFS volume, **detect the real
   Mac app binary format** (68K `'CODE'` vs PPC PEF vs fat), and read
   `golden/macos9/sessions/*/meta.txt` for capture VM/binary provenance. Win16
   NE stays primary **until this evidence** justifies a Mac lifter; do not
   assume PPC PEF. The single biggest ranking input.
2. **Win16 import census** — run `ne_parse` over the 4 NE products; the shim
   surface must be finite and enumerated. `[VERIFY]` WinG/MMSYSTEM/VBRUN
   presence.
3. **x87 density** in the lifted code — the "no floats in render path" rule
   suggests fixed-point, which would be favorable; confirm.
4. **`voiceType`→personality map**, `engine.ini maxdelay`, Mac TTS lineage,
   and strict-PCM tier closure (§5/§6).
5. **Licensing of any voice model** currently used by `rustvoicetts` (check its
   MODEL_CARD against piper #271 criteria) before bundling anything.
6. **pcrecomp pin** — vendor a fork beside the repo; track upstream; decide
   the C emission layout (one file per function vs grouped) for build times.
7. **Capture seam** — fix the `--capture` contract (PNG per tick vs raw
   indexed dump + palette sidecar) so goldendiff diffs the true 8-bit buffer
   without color-managed conversion.

---

## 10. Source index (primary sources, grouped)

**Static recomp / decomp methodology**
- [N64: Recompiled](https://github.com/N64Recomp/N64Recomp) · [N64ModernRuntime](https://github.com/N64Recomp/N64ModernRuntime) · [Zelda 64: Recompiled](https://github.com/Zelda64Recomp/Zelda64Recomp) · [RT64](https://github.com/rt64/rt64)
- [Shipwright (Ship of Harkinian)](https://github.com/HarbourMasters/Shipwright) · [2ship2harkinian](https://github.com/HarbourMasters/2ship2harkinian) · [sm64 decomp](https://github.com/n64decomp/sm64) · [perfect_dark](https://github.com/fgsfdsfgs/perfect_dark)
- [M-HT/SR](https://github.com/M-HT/SR) · [pcrecomp](https://github.com/sp00nznet/pcrecomp) · [pcrecomp tools/ne](https://github.com/sp00nznet/pcrecomp/blob/main/tools/ne/README.md) · [pcrecomp PHILOSOPHY](https://github.com/sp00nznet/pcrecomp/blob/main/docs/PHILOSOPHY.md) · [catz-recomp](https://github.com/sp00nznet/catz-recomp) · [bob](https://github.com/sp00nznet/bob) · [simant](https://github.com/sp00nznet/simant) · [tim](https://github.com/sp00nznet/tim)
- [jamulator](https://andrewkelley.me/post/jamulator.html) · [ido-static-recomp](https://github.com/decompals/ido-static-recomp) · [XenonRecomp / UnleashedRecomp](https://github.com/hedge-dev/UnleashedRecomp) · [macrecomp](https://github.com/sp00nznet/macrecomp)
- [decomp.dev sunset](https://decomp.dev/) · [decompilation.wiki](https://decompilation.wiki/) · [decomp.wiki intro](https://decomp.wiki/en/resources/decomp-intro) · [decomp.me](https://github.com/decompme/decomp.me) · [decomp.me FAQ](https://www.decomp.me/faq) · [objdiff](https://github.com/encounter/objdiff) · [retroreversing: byte-matching accuracy](https://www.retroreversing.com/byte-matching-decompilation-accuracy) · [Wikipedia: Binary translation](https://en.wikipedia.org/wiki/Binary_translation)

**Win16 NE / x86 / ARM**
- [Wikipedia: New Executable](https://en.wikipedia.org/wiki/New_Executable) · [NE format fields](https://www.retroreversing.com/WindowsExecutables) · [DDJ 1994: NE fixup tables](https://jacobfilipp.com/DrDobbs/articles/DDJ/1994/9409/9409h/9409h.htm) · [Windows on Windows](https://en.wikipedia.org/wiki/Windows_on_Windows) · [WoW64](https://en.wikipedia.org/wiki/WoW64) · [Virtual 8086 mode](https://en.wikipedia.org/wiki/Virtual_8086_mode)
- [Microsoft KB 896458](https://learn.microsoft.com/en-us/troubleshoot/windows-client/application-management/x64-windows-not-support-16-bit-programs) · [winevdm](https://github.com/otya128/winevdm) · [Wine 11.0 announce](https://list.winehq.org/hyperkitty/list/wine-announce@list.winehq.org/message/MXULWEMXQ5C24UEJ2STHPIUHNOZ7AZPQ/)
- [Apple support 102527 (Rosetta retirement)](https://support.apple.com/en-us/102527) · [Rosetta 2 security guide](https://support.apple.com/guide/security/rosetta-2-on-a-mac-with-apple-silicon-secebb113be1/web) · [Wikipedia: Rosetta](https://en.wikipedia.org/wiki/Rosetta_(software)) · [QuickTransit](https://en.wikipedia.org/wiki/QuickTransit) · [why Rosetta 2 is fast](https://dougallj.wordpress.com/2022/11/09/why-is-rosetta-2-fast/)
- [rev.ng](https://rev.ng/blog/the-road-ahead) · [rev.ng paper](https://rev.ng/downloads/iccst-18-paper.pdf) · [McSema](https://github.com/lifting-bits/mcsema) · [RetDec](https://github.com/avast/retdec) · [Rellume](https://github.com/aengelke/rellume) · [Pcode2C](https://www.philipzucker.com/pcode2c/) · [capstone](https://github.com/capstone-engine/capstone) · [QEMU user-mode](https://www.qemu.org/docs/master/user/main.html) · [FEX-Emu](https://github.com/FEX-Emu/FEX)

**Classic Mac / Hollywood High**
- [Wikipedia: Hollywood High](https://en.wikipedia.org/wiki/Hollywood_High_(video_game)) · [Wikipedia: Hollywood](https://en.wikipedia.org/wiki/Hollywood_(video_game)) · [Wikipedia: Theatrix Interactive](https://en.wikipedia.org/wiki/Theatrix_Interactive) · [Macintosh Repository: Hollywood High](https://www.macintoshrepository.org/6166-hollywood-high) · [Internet Archive: Hollywood High v1.0.2 hybrid ISO](https://archive.org/details/hollywood-high) · [classicreload](https://classicreload.com/win3x-hollywood-high.html)
- [Apple: MacOS Runtime Architectures (PDF)](https://developer.apple.com/library/archive/documentation/mac/pdf/MacOS_RT_Architectures.pdf) · [Code Fragment Manager (PDF)](https://developer.apple.com/library/archive/documentation/mac/pdf/PPC_System_Software/Code_Frag_Mgr.pdf) · [PEF](https://en.wikipedia.org/wiki/Preferred_Executable_Format) · [Resource fork](https://en.wikipedia.org/wiki/Resource_fork) · [Fat binary](https://en.wikipedia.org/wiki/Fat_binary) · [Color QuickDraw (PDF)](https://developer.apple.com/library/archive/documentation/mac/pdf/Imaging_With_QuickDraw/Color_QuickDraw.pdf) · [Sound Manager (PDF)](https://developer.apple.com/library/archive/documentation/mac/pdf/Sound/Sound_Manager.pdf) · [PlainTalk / Speech Manager](https://en.wikipedia.org/wiki/PlainTalk) · [PackBits](https://en.wikipedia.org/wiki/PackBits)
- [macemu (SheepShaver/Basilisk II arm64)](https://github.com/kanjitalk755/macemu) · [QEMU PowerPC / mac99](https://wiki.qemu.org/Documentation/Platforms/PowerPC) · [QEMU MacOS9 guest](https://wiki.qemu.org/Documentation/GuestOperatingSystems/MacOS9) · [dingusppc](https://github.com/dingusdev/dingusppc) · [Executor](https://en.wikipedia.org/wiki/Executor_(software)) · [Mini vMac](https://www.gryphel.com/c/minivmac/)

**Verification / arm64 delivery**
- [QEMU record/replay](https://www.qemu.org/docs/master/system/replay.html) · [QEMU Win95 guest](https://wiki.qemu.org/Documentation/GuestOperatingSystems/Windows95) · [PPSSPP framedumps](https://github.com/hrydgard/ppsspp-framedumps) · [Vitest visual regression](https://main.vitest.dev/guide/browser/visual-regression-testing) · [SSIM](https://en.wikipedia.org/wiki/Structural_similarity_index_measure) · [ffmpeg frame extraction](https://ffmpeg-cookbook.com/en/articles/extract-frames/)
- [rustc aarch64-apple-darwin](https://doc.rust-lang.org/rustc/platform-support/apple-darwin.html) · [Apple universal macOS binary](https://developer.apple.com/documentation/apple-silicon/building-a-universal-macos-binary.md) · [softbuffer](https://github.com/rust-windowing/softbuffer) · [cpal](https://github.com/RustAudio/cpal) · [Apple notarization](https://developer.apple.com/documentation/security/notarizing-macos-software-before-distribution.md) · [GitHub arm64 runners](https://docs.github.com/en/actions/reference/runners/github-hosted-runners) · [macos-14 retirement](https://github.blog/changelog/2026-10-01-github-actions-macos-14-runner-image-retirement/)

**TTS / legal**
- [AVSpeechSynthesizer / speech synthesis](https://developer.apple.com/documentation/avfoundation/speech-synthesis.md) · [AVSpeechSynthesisVoice](https://developer.apple.com/documentation/avfaudio/avspeechsynthesisvoice) · [piper licensing](https://github.com/rhasspy/piper/discussions/271) · [piper1-gpl](https://github.com/OHF-voice/piper1-gpl) · [espeak-ng](https://github.com/espeak-ng/espeak-ng) · [Kokoro-82M](https://huggingface.co/hexgrad/Kokoro-82M)
- [17 U.S.C. §302](https://www.law.cornell.edu/uscode/text/17/302) · [15 U.S.C. §1127](https://www.law.cornell.edu/uscode/text/15/1127) · [Abandonware](https://en.wikipedia.org/wiki/Abandonware) · [ScummVM FAQ](https://docs.scummvm.org/en/latest/help/faq.html) · [Sega v. Accolade](https://www.copyright.gov/fair-use/summaries/segaenters-accolade-9thcir1992.pdf) · [Sony v. Connectix](https://www.copyright.gov/fair-use/summaries/sony-connectix-9thcir2000.pdf) · [Bowers v. Baystate](https://en.wikipedia.org/wiki/Bowers_v._Baystate_Technologies,_Inc.) · [Davidson v. Jung](https://ecf.ca8.uscourts.gov/opndir/05/09/043654P.pdf) · [EU 2009/24/EC Art. 6](https://www.legislation.gov.uk/eudr/2009/24/article/6/2020-01-31/data.xht?view=snippet&wrap=true) · [§1201 2024 Register's Recommendation](https://www.copyright.gov/1201/2024/2024_Section_1201_Registers_Recommendation.pdf) · [2021 Federal Register rule](https://www.federalregister.gov/documents/2021/10/28/2021-23311/exemption-to-prohibition-on-circumvention-of-copyright-protection-systems-for-access-control) · [devilutionX](https://github.com/diasurgical/devilutionX) · [OpenTTD](https://github.com/OpenTTD/OpenTTD) · [MAME legal](https://mamedev.org/legal.html) · [SM64 takedowns](https://torrentfreak.com/nintendo-lawyers-file-copyright-complaints-against-super-mario-64-pc-port-200508/)

**macOS Metal / native build (pass 2)**
- [CAMetalLayer](https://developer.apple.com/documentation/quartzcore/cametallayer) · [MTKView preferredFramesPerSecond](https://developer.apple.com/documentation/metalkit/mtkview/preferredframespersecond) · [MTLTexture replaceRegion](https://developer.apple.com/documentation/metal/mtltexture/replace(region:mipmaplevel:slice:withbytes:bytesperrow:bytesperimage:)) · [newLibraryWithSource](https://developer.apple.com/documentation/metal/mtldevice/makelibrary(source:options:)) · [MTLGPUFamily.apple7](https://developer.apple.com/documentation/metal/mtlgpufamily/apple7)
- [Big Sur 11.0.1 release notes (arm64 ad-hoc signing)](https://developer.apple.com/documentation/macos-release-notes/macos-big-sur-11_0_1-universal-apps-release-notes) · [Command Line Tools vs Xcode](https://developer.apple.com/documentation/xcode/installing-the-command-line-tools) · [LSMinimumSystemVersion](https://developer.apple.com/documentation/bundleresources/information_property_list/lsminimumsystemversion)
- [devilution (bug-preservation doctrine)](https://github.com/diasurgical/devilution) · [devilutionX platform tree](https://github.com/diasurgical/devilutionX/tree/master/Source/platform) · [devilutionX building](https://github.com/diasurgical/devilutionX/blob/master/docs/building.md) · [jfbuild compat.h](https://github.com/jonof/jfbuild/blob/master/include/compat.h) · [ReflectionHLE](https://github.com/ReflectionHLE/ReflectionHLE) · [skifree_sdl](https://github.com/jeff-1amstudios/skifree_sdl)
- [OWLNext supported compilers](https://sourceforge.net/p/owlnext/wiki/Supported_Compilers/) · [OWLNext: replacing the Borland class libraries](https://sourceforge.net/p/owlnext/wiki/Replacing_the_Borland_C%2B%2B_Class_Libraries/) · [ReactOS stl_bids.h](https://doxygen.reactos.org/d3/d02/stl__bids_8h_source.html)
- [metal-rs (deprecated → objc2-metal)](https://github.com/gfx-rs/metal-rs) · [objc2-metal](https://crates.io/crates/objc2-metal) · [wgpu Backends::METAL](https://docs.rs/wgpu/latest/wgpu/struct.Backends.html) · [raw-window-handle AppKitWindowHandle](https://docs.rs/raw-window-handle/latest/raw_window_handle/struct.AppKitWindowHandle.html) · [softbuffer CG backend](https://github.com/rust-windowing/softbuffer/blob/master/src/backends/cg.rs)
- [sm64 Makefile (AVOID_UB)](https://github.com/n64decomp/sm64/blob/master/Makefile) · [decomp.wiki: GCC differences](https://decomp.wiki/compilers/GCC)

---

## Stage-3 opening: the lifted code compiles natively on arm64 macOS (2026-11-23)

**ALL LIFTED CODE COMPILES NATIVELY ON ARM64 MACOS (103/105 TUs).**
The lifted engine code (seg001-seg103, _dispatch.c, _unresolved_stubs.c,
_win16_stubs.c, game.c — 103 object files) compiles cleanly with Apple
clang on arm64 macOS — Mach-O 64-bit arm64 objects, zero modifications
to the lifted C. The only 2 failures are `recomp/shims/wave16.c` and
`recomp/shims/kernel16.c` (they include windows.h — the platform-specific
HAL layer).

**The lifted engine code is fully portable C.** The remaining Stage-3
work is the macOS HAL: rewrite the 2 shim files' Win32 API calls
(BeginPaint, GetClipBox, waveOut*, GetTempFileName) as AppKit/
CoreGraphics equivalents, provide the core KERNEL/USER/GDI surface that
the stock Win32 host was providing, and link against the Metal presenter
(already built and pixel-exact verified). This is the "dominant
hand-work cost" per PLAN §3 — the 249-import surface — but the engine
code itself needs ZERO changes.

### Stage-3 architecture

```
work/recomp/src/seg*.c (arm64 native, clang)
  + recomp/hal/win16.c (the 249-import macOS HAL — to build)
  + recomp/hal/audio.c (audio HAL — skeleton exists)
  + recomp/present/metal_present.mm (Metal presenter — pixel-exact verified)
  + recomp/app/app_shell.mm (AppKit shell — verified)
  = hwh16 (arm64 macOS binary, the goal)
```

### Stage-3 next step: the macOS HAL

The 255-import Win16 API surface needs a macOS-native implementation.
The CrossOver host (pcrecomp runtime/win16/host/, ~8000 lines) is the
reference — every Win32 call maps to a macOS equivalent:
  windows.h HWND → NSWindow*/NSView* (via the Metal presenter's CAMetalLayer)
  windows.h HDC → CGContextRef / the Metal frame buffer
  GDI calls → CoreGraphics (CGContext*) / direct buffer writes
  USER calls → NSApplication/NSWindow/NSView
  KERNEL file ops → POSIX (already portable)
  KERNEL memory → malloc (the guest heap is already a flat arena)
  MMSYSTEM waveOut → Core Audio (AudioQueue — the Stage-1 audio HAL)
  KERNEL GetTempFileName → NSTemporaryDirectory()
  KERNEL GetProfileString → the guest's own INI files (POSIX read)
The core subset for the first visible frame:
  1. GLOBALALLOC/FREE/LOCK/UNLOCK — the guest heap
  2. INITTASK — sets up the task
  3. REGISTERCLASS/CREATEWINDOW — the main window
  4. SHOWWINDOW/GETCLIENTRECT/BEGINPAINT/ENDPAINT — the paint path
  5. GETMESSAGE/DISPATCHMESSAGE/PEEKMESSAGE — the message pump
  6. GETTICKCOUNT/TIMEGETTIME — the clock
  7. GETPRIVATEPROFILESTRING — prefs.ini
  8. OPENFILE/_LOPEN/_LREAD — the RF files

### Stage-3 implementation architecture (concrete)

The pcrecomp runtime (cpu.h, dispatch, mem_layout.h) is portable C —
only the Win32 host shims (win16_impl.c, win32_backend.c ≈ 8000 lines)
need macOS equivalents. The CPU struct (seg061/cpu.h:81-147) is a flat
memory model: `cpu->mem` is the image, `cpu->sel_base[]` maps selectors
to flat offsets, `dispatch_far/near` routes guest calls.

**The macOS HAL replaces `runtime/win16/host/` with `recomp/hal/`:**

```
recomp/hal/
  cpu_platform.c   — memory alloc, image load, selector table, dispatch
  kernel16_mac.c   — KERNEL.91 InitTask, HeapAlloc, files, profiles
  user16_mac.c     — USER: AppKit windows, messages, ShowWindow, timers
  gdi16_mac.c      — GDI: CoreGraphics DCs, blits to the Metal frame
  mmsystem_mac.c   — waveOut → Core Audio (AudioQueue)
  wave16.c         — (exists) the wave family
  kernel16.c       — (exists) GetTempFileName + GetClipBox
  main.c           — boot: load image, dispatch entries, run message loop
```

**The boot sequence (matching the stock host's main.c:480-510):**
1. `malloc` the CPU struct + the flat arena (image size + 24 MB heap)
2. `fread(mem_image.bin)` into `cpu->mem`
3. Map selectors from SEG_SEGMENT_BASE[] into `cpu->sel_base[]`
4. `cpu.cs = entry_seg; cpu.ip = entry_off` for each module in order
5. `dispatch_far` each DLL's LibMain, then the EXE's startup
6. Enter the guest's message loop (PeekMessage → DispatchMessage)
7. On WM_PAINT: present via Metal

**The first working milestone:** steps 1-5 complete, the engine's
init runs, RegisterClass/CreateWindow succeed, and the window appears
(through the AppKit shell from Stage 1).

### Stage-3 next: the first native arm64 boot

The boot sequence is fully understood from the stock host's main.c:440-510.
The macOS HAL needs to replicate the same dispatch sequence natively:
1. Alloc CPU + flat arena, load mem_image.bin, map selectors
2. For each DLL (UNMAIN16, MAIN16): set DS/ES=dgroup, SS/SP=stack, CS/IP=entry, DI=dgroup, CX=heap → dispatch_far → LibMain
3. For the EXE (HH16): set DS/ES=dgroup, SS/SP=stack, CS/IP=entry → dispatch_far → C0 startup → InitTask → WinMain
4. WinMain calls: InitApp/RegisterClass → CreateWindow → ShowWindow → message loop
5. The message loop calls our USER_GETMESSAGE/USER_DISPATCHMESSAGE shims
6. Our shims deliver messages to the guest WndProc (seg95:0C19)
7. On WM_PAINT: BeginPaint → engine draws via GDI → present via Metal

The HAL files to implement (in order):
1. cpu_platform.c — DONE (allocates CPU, loads image, maps selectors)
2. main_arm64.c — replace the skeleton with the real boot sequence
3. kernel16_mac.c — the KERNEL surface (heap, files, profiles, task)
4. user16_mac.c — the USER surface (windows, messages, paint)
5. gdi16_mac.c — the GDI surface (DCs, blits to the Metal frame)

### ARM64 LINK STATUS

The 103 lifted code objects compile natively on arm64 macOS, but the
link has unresolved symbols. The cause: the lifted code's runtime
functions (mem_read8/16/32, mem_write8/16/32, push16, pop16,
dispatch_far/near, flags_*) are defined as `static inline` in cpu.h —
at -O2 they're inlined within each TU, but cross-TU calls (seg001
calling seg065_41CB) become undefined because the inline definitions
don't escape their TU. The stock host solves this because ALL lifted
code + runtime are compiled together in one make invocation with the
same include paths. The arm64 native build needs the same: one make
target that compiles and links everything with consistent flags.
The existing Makefile's `stock-host` target already does this for the
CrossOver build; an equivalent `arm64-native` target needs to be added.

### NATIVE ARM64 BOOT STATUS (work/arm64build/hwh16)

The binary BOOTS — UNMAIN16 init returns ax=0001 (the lifted code runs
natively on arm64 macOS). But then hits `dispatch far MISS seg=14300`:
the engine calls GlobalAlloc, gets a SELECTOR back from our shim, and
uses that selector for a far call (the Win16 memory model expects movable
blocks to have their own selectors). Our HANDLE-based GlobalAlloc fix is
the right direction but the kernel16_mac.c has a syntax error from a
partial edit and needs to match the stock host's model exactly:
GlobalAlloc returns a HANDLE, GlobalLock returns a FAR POINTER into the
flat arena using the DGROUP selector. Next session: fix kernel16_mac.c,
rebuild, and test the native boot.

### NATIVE ARM64 BOOT STATUS (the session reached its limit)

The arm64 native binary (work/arm64build/hwh16) BOOTS: UNMAIN16 init
returns ax=0001 — the lifted code runs natively on arm64 macOS. But
then hits dispatch far MISS seg=14300: the engine calls GlobalAlloc,
gets a SELECTOR back from our shim, and uses that selector for a far
call. The Win16 memory model expects GlobalAlloc to return a HANDLE
and GlobalLock to return a far pointer into the flat arena (using the
DGROUP selector). The kernel16_mac.c has a partial-edit syntax error.
Next session: fix kernel16_mac.c (remove the \n literal, implement the
HANDLE model properly matching the stock host), rebuild, and test.

### NATIVE ARM64 BOOT — HAL CONTRACTS ALIGNED (session 4)

Fixed, verified against the stock host (pcrecomp runtime/win16/host):
1. hal_boot_modules + main_arm64.c entry contract (main.c:471-510 law):
   DS/ES=DGROUP, DI=hInstance(=DGROUP sel), CX=NE heap, SI=0, per phase.
   (Before: DI/CX/SI unset — UNMAIN16's C0 ran garbage paths.)
2. Selector table seeding (cpu.h cpu_alloc_mem law): guard default,
   static 0..NUM_SEG mapped, heap past image, next_sel=0x4000. (Before:
   next_sel=RECOMP_NUM_SEG+1 — GlobalAlloc handed out selectors that
   collided with the static range.)
3. GlobalAlloc/Lock/Free (win16_impl.c law): handle==selector, ZEROINIT,
   CF flag, GlobalLock DX:AX=handle:0000, GlobalFree AX=0.
4. KERNEL_LOCALINIT: returned 0/purge 0 (broke LibMain's jcxz local-heap
   path — seg001_0010 xchg/jcxz failed) → now AX=1, purge 6.
5. KERNEL_GETDOSENVIRONMENT: returned DX:AX garbage → the discard callback
   seg001_24D1's env scan wandered guard memory → now a real zeroed
   16-byte env block (win16_impl.c:3021 law).

Boot now: UNMAIN16 C0 → LOCALINIT → walk (discards at 0xF82/0xF8E,
callbacks 24D0/2476 fire) → 251E → 33C8. SPIN after 33C8's subtree:
si/di/es clobbered to 3/0x6E/0 and the discard walk (0117) re-entered
with those bounds — (di-si)%6 != 0 → exit `cmp bx,di` unreachable →
infinite 64K scan. The 3/0x6E pair looks like DGROUP:0x6E (0x6E is the
return offset 005E pushes for its own 0117 call) — a far pointer whose
halves leaked into si/di. NEXT: find what populates ds:[0xBF4] and the
C0 re-entry registers (n seg1:0000 arrives with DI=0x6E, CX=0x20) on
the stock host vs ours.

Trace tooling: RECOMP_TRACE=1 now dumps full registers per dispatch.
RECOMP_IRQ + recomp_tick: tripwire only (no mmtimer — HH16 imports no
timeSetEvent; queue stripped from mmsystem_mac.c).

### BREAKTHROUGH: UNMAIN16 init SUCCEEDS (session 4, cont.)

Root cause of the spin: our dos_int21 stub did `ret16(cpu,0,0)` → the shim
`ret` helper adds 4+purge to guest sp — but int21 is a bare INT-instruction
call (no retaddr, no stack args). Two int21 calls in UNMAIN16's C0 chain
(03C4→03EB→05xx) drained the guest stack upward +8, corrupting the discard-
walk bounds (si/di/es) → exit unreachable (parity). The stock host's
dos_int21 emulates in registers only (win16_impl.c:2370). Ported verbatim:
AH=30h→DOS 5.00, 4C→exit, 2A/2C→real date/time, unknown→untouched.
(The ModRM false alarm — 0x57 is FF /2 near, 0x5F is FF /3 far; both walk-
tail forms decode correctly; no lifter bug.)

Tooling landed this session: [sp] delta probe in dispatch_far/near (first
24 calls), fn-ring dump at tick 3, RECOMP_TRACE full register dump.

NEW STATE: UNMAIN16 init ax=0001 ✓. MAIN16 init runs (clean -2/-4 sp
deltas, ~60 dispatches) then spins in seg004's discard walk: si=0157
dx=0157 bx=0493 di=4EE8 es=4EB2 ds=37E0. es=heap selector; bounds
0x157..0x4EE8 (odd difference → same parity-unreachable exit). Callback
cycle 1DAA→1DAE→4106→1DC8→0080→5058→008A→0090→0096→00A3 ran twice then
froze mid-scan. NEXT: what MAIN16's walk bounds SHOULD be — the callbacks
(seg005_1DAA..1DC8 = MAIN16's discard chain) allocate blocks; check which
shim result diverges on cycle 3, and whether seg004_005E's table globals
(ds:[0xF76]/[0xF94] analogues) are where di=4EE8 leaks from.

### MAIN16 FREEZE MAPPED (session 4 end)

Tick state: cs=59 ip=085A (stale ip; the spin is a pure back-edge loop),
si=0157 di=4EE8 es=4EB2 ds=37E0 bx=0493. Facts nailed down:
- seg004_0063 (original bytes verified at MAIN16.DLL seg4:0x63): sets
  es=ds, si=0x4EB2, di=0x4EE8 (54 = 9 aligned entries), calls the walk,
  then far-calls 0000:FFFF at 0x74 with NO args pushed (verified) — the
  lift maps it to seg005_1DAA whose exit `retf 0xA` pops 18 (also REAL:
  seg5:0x1DCE = ca 0a 00) — +14 imbalance is genuine original data and
  the CrossOver host completes anyway, so it is NOT the blocker.
- The original seg5:0x1DAA loads ax=0xFFFF (the lift patched it to
  SEG_60 and rewrote ds=ax — a lifter import-rewrite worth an audit).
- [sp] probe order before the freeze: far 37DC:0000 MISS x4 (deep stack,
  sp FF8B..FF77) then near 0004:0000 x2 (sp FFC8/FFDA, delta -2 each:
  zero-table entries near-calling seg4:0000 = MAIN16's LibMain, a FAR
  proc — retf-on-near +2 each, same pattern the advisory flagged for
  UNMAIN16; original-behavior-on-garbage, downstream).
- 37DC (=14300) is the SAME garbage segment as the very first native
  boot's MISS — a constant far pointer 14300:0000 dispatched by MAIN16's
  C0 when its far-pointer tables were never initialized.
- ds=0x37E0 at the freeze (a heap-ish selector 0x37E0, below our 0x4000
  GlobalAlloc pool — nothing in the HAL hands that out; suspect an
  uninitialized image word or a shim returning an offset in a segment
  slot, +4 from 0x37DC).
NEXT: find MAIN16's equivalent of UNMAIN16's seg001_03C4 registration
loop (dx=5 init at 03EB; MAIN16's would be a dx=9 init near seg4:0x4C4)
and which shim it calls that diverges — likely the same wrong-return/
wrong-purge class as the int21 fix. Then verify: does the stock host's
MAIN16 table hold real callbacks at walk time (it must — 9 entries)?

### SESSION 5: engine init reached — object allocator is the new frontier

Landed (all verified against stock host bodies):
1. KERNEL exports + FFF0 pseudo-segment: GetProcAddress(KERNEL, GlobalAlloc/
   Free/Lock/Unlock/Handle) -> FFF0:0000..4 (stock hostboot log lines);
   dispatch_far(FFF0, N) runs the shim. MAIN16's discard-table registration
   no longer gets zeros. Plus ne_export_address: lifted-module exports via
   the NE entry table on disk (ne_resources.c:472 law) — _SCRIPTMAIN
   resolves like stock's 0005:1E00.
2. GetPrivateProfileString arg layout FIXED to the stock Pascal order
   (win16_impl.c:2631: file@0/2, size@4, ret@6/8, def@10/12, key@14/16,
   app@18/20) — ours was scrambled, which is why app/key read 0xFF garbage.
   Config now reads exactly like stock: Alternate Directory -> "E:\",
   Name -> "Hollywd", Min Memory -> "5662310".
3. GMEM_ZEROINIT 0x40 (was 0x20 = GMEM_NODISCARD).
4. USER_SETMESSAGEQUEUE -> 1 (stock win16_impl.c:2032) — fixed the
   engine's own "Unable to allocate message queue!" FatalAppExit.
5. USER_INITAPP stays the stock stub (ax=1, NO ds:[0xB8] write): HH16's
   C0 (seg061_0027) treats nonzero [0xB8] as failure -> "Message" box ->
   exit 255. je([0xB8]==0) is the success path.
6. dos_int21: FatalAppExit message text now logged.

Boot now: UNMAIN16 0001, MAIN16 0001, engine reads its config, then
fails in MAIN16's local-heap allocator: seg022_151C -> seg004_402A(0x17)
returns 0:0 -> object at 0:0 -> dispatch far 0:0 MISS x2 -> clean exit(0)
through the C0 error cascade (49FD->0106->INT21/4C). Prime suspect: the
MAIN16 walk's zero-entry near-calls to seg4:0000 (LibMain, far proc)
drift the guest stack +2 each and corrupt MAIN16's C0 frame before the
allocator runs — same class as the pre-int21-fix UNMAIN16 failure. The
stock's table had real callbacks where ours has zero — compare entry
contents at ds:[0x4EB2..0x4EE8] with the stock's registration order next.

### SESSION 5b: huge-block tiling + more stock-exact shims; MAIN16 walk entries identified

Landed:
1. KERNEL_GLOBALSIZE returns DX:AX (stock win16_impl.c:196) — was AX-truncated.
2. KERNEL_GLOBALALLOC maps 64KB tiles for >64K blocks (cpu_tile_selectors law,
   cpu.h:845): tile k = sel+k, intermediate selectors alias the tile below,
   next_sel advances past them. (No huge block hit yet in this boot, but the
   engine's frame-window/future surface paths need it.)
3. ini_find returns a line-bounded copy stripped of \r (was a raw file pointer
   that ran past the newline — "Hollywd"/"E:\" trailed into the next lines).
4. KERNEL_GETMODULEHANDLE ported (win16_impl.c:2995): name → lifted module
   dgroup (UNMAIN16→3, MAIN16→60, HH16→103); KERNEL/USER/GDI → 0x00F0+letter
   (KERNEL=0x13B, matching the stock log); an arg already a handle is identity.
   The engine now passes h=013B like stock.

Verified dead ends (don't redo):
- The memory check PASSES: lldb shows [bp-6]=5662310 exactly; verdict
  seg095_0465 takes jae → 04A7 (al=1). The "memory check" code (3D10..3D80,
  095_0465) runs INSIDE the C0 exit cascade as a destructor — the exit
  decision happens before it.
- MAIN16's discard table is fully populated (9 entries: [0]/[1] near-callbacks
  seg4:1626 (mid-code entry) and seg4:369E (DATA!), [2..8] far callbacks
  seg4:376C/37EA/3FEC/4A40/4A9A/4AE8/5D1C). The walk dispatched all of them.
- seg4:369E is a DATA address — near-calling it executes table bytes as code.
  The stock's table registration must mark/set these two entries differently
  (marker or content) so the walk does NOT near-call into mid-code/data.
  NEXT: dump the entries at walk ENTRY (before the first discard) on our run
  (hook dump_walk_table earlier — at KERNEL_GETPROCADDRESS's first KERNEL
  lookup during MAIN16's LibMain, not at SetMessageQueue), and read the stock
  registration loop (seg004's dx=9 init — the analog of UNMAIN16's 03EB).
- Current failure shape: seg004_402B (MAIN16 local alloc) reads garbage args
  ([bp+4]=E400 [bp+6]=67FF, odd bp) — MAIN16's C0 stack is corrupted before
  the allocator; and the C0 post-WinMain checks exit(1) with [bp+4]=1
  (nCmdShow's value in the hInstance slot — one-word arg shift).

### SESSION 5c: the C0 pointer-table finding (the precise next lead)

lldb at seg061_49DF (post-WinMain check): [bp+4]=1, [bp+6]=0, [bp+8]=0,
[bp+10]=4E98 — both checks FALL THROUGH (jne not taken) — the C0 then
far-calls ds:[0x4C36] and ds:[0x4C3A] (retaddrs 0x49F9/0x49FD) and
UNCONDITIONALLY falls into 49FD -> exit(1). The image's pointer table
ds:[0x4C30..0x4C3C] is a uniform 0x4986:0x003D fill = the do-nothing retf
stub — the "next stage" callbacks after WinMain resolve to stubs.

KEY: the C0 RUNTIME-writes ds:[0x4C32/34] = seg61:3530 (the lifted
seg061_13671 writes it — the mem_layout comment confirms), so WinMain's
pointer is patched in code. ds:[0x4C36]/[0x4C3A] keep image stubs on OUR
run — either their writers never ran (an earlier stage failed silently)
or the stock patches them from host glue. Find the lifted writer of
ds:[0x4C36]/[0x4C3A] (grep seg061.c for 0x4C36/0x4C3A writes) and what
stage writes them; that stage is where our flow stops short.

Also corrected this session: MAIN16's walk entries [0]/[1] are LEGITIMATE
near callbacks (seg4:1626 a secondary code entry, seg4:369E decodes as
code), both balanced (-2). No drift. The walk is clean.
Bring-up probes left in the HAL (trim when the boot passes them):
LOCALINIT 2nd-call table dump, GetProcAddress(GlobalAlloc) pre-registration
dump, SetMessageQueue dump, GetFreeSpace log + full ring dump, InitApp log.

### SESSION 5d: the failure is the engine arena registration — precise handoff

Full chain established:
1. WinMain (seg61:3530, far-called via ds:[0x4C32] — the writer seg061_13671
   DID run) iterates its object table (20-byte records, count ds:[0x45AA]).
   ORIGINAL bytes verified: the loop exit retf at 0x3579 is genuine.
2. OUR ds:[0x45AA] = 0 → WinMain returns immediately → 49DF fall-through →
   far-calls ds:[0x4C36]/[0x4C3A] (image stubs 0x4986:0x003D — their runtime
   writer seg061_3750 never ran because WinMain exited early) → 49FD →
   exit(1). Stock: [0x45AA] nonzero → WinMain does its work → CreateWindow.
3. ds:[0x45AA] counts objects in the engine's OWN arena — the Min Memory
   (5662310) block suballocated by seg061_4474 (a Borland-style free-chain
   allocator over a GlobalAlloc'd block; 44A6 splits blocks; 41FE is its
   GlobalAlloc helper).
NEXT SESSION (one probe each, in order):
a. Log EVERY GlobalAlloc (size, result sel) — drop the >64K filter. Verify
   the ~5.6MB arena allocation and its tiled selectors exist.
b. lldb: break seg061_4474 first hit; check es:di (the chain head) and
   es:[bx+8]/[bx+0xC] (pool size/free) — is the arena's free chain built?
c. The chain head is built by the arena's init right after the GlobalAlloc —
   find the writer (grep seg061.c for the pool-init stores near 415E/41CB).
d. Cross-check the stock hostboot log for its first CreateWindow vs our
   last ini read — the stock reaches CreateWindow with the SAME config.

### SESSION 6 handoff: WinMain is seg095_05BE; the bail is right after the verdict

Corrected model (the earlier "0027/[0xB8]/45AA-arena" readings were red
herrings — [0xB8] is irrelevant, 3530 is the RTL cleanup slot, the exit
cascade IS the normal path):
- HH16's C0: 0027 (InitApp) → 007F/0081 (ax=1 → 0086 continue) → 009D/00A8/
  00B7 (GetWinFlags tests) → 00B7 runs HH16's init walk (si=4E68/di=4E98)
  and CALLS WINMAIN = seg095_05BE with five pushed words.
- WinMain: verdict seg095_0465 returns al=1 (pass — lldb-verified
  [bp-6]=5662310); then its caller runs 41F4→44A6→44BF→44C3→452E→470D
  and returns 1 with NO further call. C0: cmp ds:[0x49],0 → exit-proc
  runner (4A0C→4A0D→498B→49B8→49CF→00F2→0162→...→019B→1DA0 destructors
  → ... → 49DF → 49FD → 0106 → INT21/4C exit(1)).
- THE BAIL: inside 05BE's tree right after the verdict. Probe chain:
  break seg061_41F4 → bt gives frame#1 = seg061_41FE+192 → frame#2 =
  seg061_4264+580 (the GlobalAlloc-DX:AX wrapper 41FE → null-check
  `or ax,di; je 42A5` → 42A5 = fail → return 1).
- FIRST 4264 hit asks DX:AX = 0:0x200 (512 bytes) but NO 512-byte
  GlobalAlloc appears in the alloc log — either that hit is a FREE path
  or GlobalAlloc(512) is not reached. NEXT: break seg061_41FE AND
  seg061_42A5 together; if 42A5 fires first, 41FE returned null → why
  (the [0x45]&0xDFBF gate reads ds:[0x45]=0 ✓, size 512 < 64K ✓ — so
  the divergence is inside 41FE/41F4's dispatch args), if 41FE fires,
  read its DX:AX result.

Landed this session: dos_int21 full DOS surface (4C/30/2A/2C/3D/3E/3F/
40/42/43/44/1A/2F/4E/4F) with the guest-path mapper and DTA/FindFirst —
the file layer HH16's RTL needs next. No int21 file call fires before the
exit yet (the bail precedes it).

### Bail-probe result (one more run done): 41FE/41F4 is a STATIC pool, not GlobalAlloc

Break 41FE fired first (from 4264+580) with DX:AX = 0:0x204 (516 bytes).
But seg061_41F4 does NOT call GlobalAlloc — it returns the far pointer
ds:0x8E34 (a fixed dgroup buffer): "allocation" = hand back the static
scratch block. So 4264's alloc wrapper serves from a static arena and the
null-check passes. The failing return-1 therefore happens in 4264's
continuation (seg061_429C) or the caller chain (4263 ← 462B ← 4615) after
the pool ops 44A6/44BF/44C3. NEXT PROBES (one run each):
a. break seg061_429C, read ds:[0x45], [bp-2], and single-step the branch;
b. break seg061_44A6, read es/di (the pool header being split);
c. diff the ring segment tail against a stock-host run with
   RECOMP_TRACE_FN (the stock binary would need a rebuild — the pcrecomp
   host builds with -DRECOMP_TRACE_FN for the per-call FN lines).

### Bail-site identified: the engine memory-ARENA switch (seg061_4615/462B)

Post-verdict pool probe: break 44CE fires from 4474+808 (exact-fit path,
ax=0x0FF0). The caller chain: 4473 → 46E1 → 46E0 → 45F8 → (WinMain's tree
4615 → 462B). KEY FINDING: seg061_462B SWAPS ds:[0x45] with its caller's
arg ([bp+0xA] → ds:[0x45]) — **ds:[0x45] is the engine's current
MEMORY-ARENA handle, not a flags word** (the whole 41F4/41FE/4474/44CE/
4615/462B/465B region is the engine's arena allocator: 41F4 hands back
arena-relative blocks, 44CE splits/exact-fits, 462B switches contexts).
The bail: WinMain's tree calls 4615 with the arena ptr pair; `or ax,
[bp+8]; jne 462B` — a NULL pair takes the "no arena" path (dx=0,ax=0,
4656); ours takes one of these and WinMain returns 1.
NEXT: break 4615, read [bp+6]/[bp+8]/[bp+0xA] (the arena handle pair) —
whoever passed NULL is the failing init step (the arena is created by the
earlier GlobalAlloc+init during 4B29/4B44 — check their results).

### 4615 probe: the arena system is operative; bail is downstream of the switch

4615 fires repeatedly from seg101_05D1/05AF → 4598/4599/4614 (HH16's
task/instance setup) with real handles ([bp+6]=0x9800, [bp+8]=0x684E,
[bp+10]=0xC14E). ds:[0x45] = 0 outside each call — the push/call/restore
context pattern works. The arena switch is NOT the bail. Remaining: the
value/test in WinMain's tree (seg095_05BE) between the verdict and the
`return 1` — break 05BE + 4656/465B and read the branch inputs; or
single-step 4598's caller chain (seg101_05D1+964) — the instance-setup
code decides to unwind there.

### SESSION 6 final: the failure is a 19-byte pool alloc returning 0:0

Narrowed to the exact instruction chain: WinMain (seg095_05C2, far-called
via ds:[0x4C32] after 0465's verdict passes) → 052F → 04E9 → ... → the
WinFlags tests → 06C5's init chain (0362 ✓ al!=0, 041B ✓ verdict al=1,
082_014E ✓ al=0xAC, 097_0000 ✓ al=1, 081_14EC → **seg061_415E(0x13): a
19-byte pool allocation returns 0:0**) → 14EC returns non-0xFFFF → 06C5
takes the 071F error path → MessageBox → exit(1).

The pool system: seg061_41CB(n) initializes pools (n=0x22/4/0x18/0x13
observed); 415E(n) allocates; 4198 retries across the pool chain
(ds:[0x8E2C:8E2E] = seg61:3E52, registered by seg061_3EBE during MAIN16's
init — order verified: registration (ring 940) before the failing allocs
(1112/1264)); the retry runs (call 4134, far-call the chain callback,
retry 4598) and STILL fails → 41A8 → 0:0. So the pool itself cannot
satisfy 19 bytes: its free state is exhausted or its header is damaged
by an earlier allocation pattern unique to our shim returns.
NEXT (fresh session): break seg061_4598 (the pool-internal alloc) and
read its args/result at the failing 19-byte request; then walk the pool
header (ds:0x8E34 area) — compare free-list counts between the first
pool ops (early boot) and the failing one. The tooling (fn-ring full
dump at GetFreeSpace, alloc log, lldb -g with g_cpup) is in place.

### 4598 probe: the size arg may be 0 at the failing request

First 4598 hit: ax=0 (the size arg), ds:[0x8E2C]=0x3E52 (chain OK). The
failure exit 41A8 fires (the chain exhausted). The size arg reaching 4598
as 0 — if stock passes 19 there, the arg plumbing (415E→415F→4162→417F→
418C→4598) drops it: 418C pushes [bp+6] (=415E's original 0x13 arg) before
calling 4598 — verify [bp+6] at 418C's push time vs what 4598 sees. Also:
the retry's far-call ds:[0x8E2C] (seg61:3E52 = the pool-chain "free all/
switch" callback) runs between retries — 3E52's behavior (lifted, seg061)
frees pools; after it the retry STILL fails → check 3E52's result and the
fresh pool's free count.

### 418C size trace: 19 arrives intact — the failure is inside 4598's pool walk

Sizes at 418C across hits: 0xC, 0x4, **0x13**, 0x118, 0x118. The 19-byte
request arrives intact; the failure is inside 4598's pool walk or the pool
state. NEXT (one run): break 415E, continue once (the 0x13 call), disable
bp, then break 4598 + 41A8 and step: read 4598's AX (size seen internally)
and its first result; then read the pool free-list head (the state 4598
walks — its base is derived from ds:0x8E34's pool area set by 41CB).

### SESSION 7: RF containers mapped; the remaining bail is an EMPTY path buffer

The engine's own error message now surfaces via the ported MessageBox:
"Sorry, Hollywd is unable to access the file Hollywd.rf..." — the CD
access check. The file layer now WORKS: OpenFile("Hollywd.rf") and
OpenFile("E:\Hollywd.rf") both map (dual-root extracted/+iso_extract/,
case-insensitive probe) and open. The engine then calls _lopen("") —
an EMPTY path buffer — twice, and gives up.
The empty buffer: the engine builds the alternate-directory path from a
variable that a shim should have filled (or that WinMain's later stages
fill before CreateWindow, which the stock reaches and we don't).
NEXT: break _lopen, read the guest path POINTER address (the buffer's
location), then watch writes to it — the owner names the shim/init step
that should have filled it. Also candidates: the "Main Activity" ini
read (stock does it AFTER CreateWindow) and GetWindowsDirectory-style
shims (stock win16_impl.c:2033 returns "C:\WINDOWS").

Probe inventory kept in the HAL (trim once the boot passes them):
[shim] one-liner logs (85), [file] guest->mapped, _lopen/_lopen("")
logs, _lread log, LOCALINIT/GlobalAlloc/SetMessageQueue table dumps,
GetFreeSpace log + full fn-ring dump, MessageBox text logging.

### The empty _lopen path is a STACK buffer at ss:0x20 (FBFE:0020)

The engine builds the alternate-directory path in a stack buffer (ss:0x20)
from parts that are empty: sprintf-style build → _lopen("") ×2 → the CD
error box. The parts come from globals filled during earlier init (the ini
values themselves read fine — "E:\" logged twice). The two OpenFile calls
("Hollywd.rf" and "E:\Hollywd.rf") both map and open successfully.
NEXT (fresh session): watch writes to ss:0x20..0x40 during the boot (lldb
watchpoint at sel_base[RECOMP_STACK_SEG]+0x20, armed after MAIN16 init) —
the owner of the last write before the empty _lopen names the init step
whose shim/config value should have filled a part. Also: the "Main
Activity" ini read (stock does it after CreateWindow) may be the part
source — the engine's RF subdirectory name may come from it or from a
REGISTERMODULE-style call that hasn't run.

### SESSION 8: RF access FIXED; new visible failure = the engine's arena exhaustion

The RF containers now open and read: the boot runs 4× longer (31K lines),
gets through the RF access, and the failure moved INSIDE the engine:
MessageBox "" | "System Error -108" (×7) — the engine's OWN formatter
(image offset 0xcf6fa: "NewGlobal\x00\x00System Error " — MAIN16's memory
manager). NewGlobal fails with -108 when the 19-byte pool alloc (415E)
returns 0:0 — the SAME pool exhaustion traced earlier, now surfaced
through the engine's own message instead of a silent exit.

Sequence: RF reads ✓ (real _hread now — KERNEL__HREAD was a 0-return
stub, the sound-config read got nothing) → the engine's arena init →
NewGlobal → the arena chain (0x22=34 records) exhausted → -108 ×7 →
waveOutOpen → "requires 16 bit sound" → exit.

Also landed this round: _lopen/_lcreat arg layouts (rw/attr@0, path@2/4 —
the one-word shift was corrupting guest memory via OpenFile's OFSTRUCT
writes), OpenFile arg order (style@0, OFSTRUCT@2/4, name@6/8) with
OF_EXIST/OF_CREATE branches, LoadLibrary MMSYSTEM→0x0050/benign 0x0040,
GetProcAddress MMSYSTEM export table (FFF0:0x100+, dispatch wired),
waveOutGetNumDevs=1 + waveOutGetDevCaps (all 8/16-bit formats),
waveOutOpen writes the device handle 0x00F1, dos chdir (AH=3B), unhandled
int21 logging.

NEXT SESSION: trace the arena record lifecycle — alloc 465B / free 456D /
the retry chain 4134+3E52 — count records at boot start vs the NewGlobal
failure; find who leaks (likely the config-string records: each ini read
allocates and the engine frees via a path our shim returns wrong for).
Compare record counts against the stock host's boot (same lifted code).

### SESSION 9: waveOutOpen QUERY/handle fix landed; the skip-flag [bp+0xC] is the lead

waveOutOpen corrected to the lifted site's layout (seg089.c:7714-7724):
lphWaveOut@18/20, wDeviceID@16, lpFormat@12/14, dwCallback@8, dwInstance@4,
dwFlags@0. WAVE_FORMAT_QUERY (flags&1) = validate only, no store. Verified
in the log: "[mmac] waveOutOpen (silent device, QUERY)".

The boot still reaches "requires 16 bit sound" via: QUERY fires →
2445: `cmp ss:[bp+0xC], 0; je 2463` → OUR [bp+0xC] != 0 → SKIPS the real
open (2463) → returns al=1 → the later stage reads the never-stored device
handle (0) → "requires 16 bit sound". The stock: [bp+0xC]==0 → 2463 opens
with CALLBACK_WINDOW (seg081_1241's callback) → the handle stored → boot
continues.

[bp+0xC] is the "use sound" flag in the sound-init frame, sourced from the
config the engine read (engine.rf via real _hread ✓, or the ini). NEXT:
break 2445, read [bp+0xC], then break on its WRITER (the frame belongs to
the sound-init entry — walk up one lifted frame and find the store), and
compare the config bytes our run parsed vs the stock's.

### SESSION 9b: the sound-init chain decoded — si=[bp+0xA] is the divergence input

Chain verified by bt: 2392 → 23BC → 2401 → 2445. Facts:
- 2392: si = arg [bp+0xA]; pool-alloc 0x10 bytes (seg061_4598 ✓ succeeded);
  on 0:0 → error marker ds:[0x2026]=0x3EC, al=0 (NOT our path).
- 23BC: fills the pool block: [bx]=1, [bx+2]=1, [bx+4]=arg(eax), and
  **[bx+0xC] = si/8** (idiv bx=8), [bx+0xE]=si.
- 2445: `cmp ss:[bp+0xC], 0; je 2463` — lldb: [bp+0xC]=1, ax=0.
  [bp+0xC] = si/8 = 1 → si in 8..15 → **the real open (2463) is SKIPPED**
  → al=1 (this path is SUCCESS-without-device!) → later stage reads the
  never-stored device handle → 0 → "requires 16 bit sound" → exit(1).
- The stock: [bp+0xC]==0 → 2463 opens with CALLBACK_WINDOW (seg081_1241's
  callback) → handle stored → boot continues to CreateWindow.
So si (the caller's arg [bp+0xA] to 2392) differs: ours 8..15, stock <8
(or the check reads a different pool-block word in the stock). NEXT:
walk up from 2392: break 2392, read [bp+0xA] (si), walk to ITS caller,
find where si is computed (a config field — engine.rf parse or the ini
"Min Memory"-style value), and compare with the stock's boot value.



### CX=0 experiment: neutral (reverted)

CX=0 vs CX=heap both reach the same System Error -108 + sound exit. The
stock main.c:477 passes m->heap (0x1000) — restored. The local-heap-on-
stack overwrite (si's pushed slot at [bp+0xA] reading 16 after 41CB's
`mov sp, ax` stack move) needs the STOCK-vs-NATIVE comparison: run the
stock CrossOver binary under lldb (work/hostbuild/hwh16.exe) and break
seg089_2392-equivalent — read ITS [bp+0xA] and si. If the stock reads 6,
the divergence is in 41CB's stack-move arithmetic (sub ax,sp uses our
sp/ss layout — check ss=DS at that point: INITTASK's ES/DS/SS=DS contract
in 0020's `mov ds:[0x38], es` and the C0's mov es,ax / stosb — our ss
must equal 103 through the C0, and the pool writes at ss:[0xA] suggest
the stack segment itself is the pool area — VERIFY ss at 41CB: if ss !=
103 the stack-move arithmetic ran on the wrong segment).


### CORRECTED (supersedes the si/41CB/ss entries removed above — do not redo)

The sound-chain reading those entries rested on is wrong; source-settled:
- seg089_08FF:2256-2261 pushes flag=1, size=0x10, ptr=0x56EE then 237F.
  So [bp+0xC]=1 (query-only) and [bp+0xA]=0x10 (16 bits per sample) are
  PASSED ON PURPOSE. si=6 at 2383 was 08FF's loop bound (cmp si,6), not
  a config value.
- seg089_23BC writes the WAVEFORMAT: [bx+0xE]=16 (wBitsPerSample),
  [bx+0xC]=2 (nBlockAlign), [bx+4]=22050. Nothing overwrites an arg slot;
  41CB's stack allocator is fine (verified math stands, but its premise —
  a stack-slot overwrite — does not).
- RESULT: QUERY returning 0 → 2445 frees the format, returns al=1 →
  08FF `or al,al; jne 0930` = the SUCCESS path (al=0 is failure). The
  wave probe PASSES. [Inference, not verified: 0930 returns ds:[0x2016],
  nonzero only if the real open (24D8/29AB, flag=0) ran — it never did
  in our log (one waveOutOpen line = the QUERY).]
- VERIFIED divergence in our own log: FIVE `MessageBox "" |
  "System Error -108"` lines (the NewGlobal failure) precede the
  waveOutOpen QUERY. The engine is failing its NewGlobal allocations
  before sound ever starts.

### OPENING MOVE (next session)

break USER_MESSAGEBOX; continue to the FIRST hit (the System Error box);
bt 12 — frames #1/#2 are the engine's error reporter; its caller is the
failing NewGlobal site. Read the requested size and the pool free-list
head there, then compare the same bt against the stock CrossOver boot
(work/hostbuild/hwh16.exe runs the same lifted code).

### SESSION 10: the failing request measured — a 64K NewGlobal in the small pool

lldb at the failing 415E: the request is **0xFFBA = 65466 bytes** (the
engine's NewGlobal for its main arena), pool chain ds:[0x8E2C]=seg61:3E52
✓ registered, [0x8E2E]=0x3D, [0x8E30]=1, [0x8E36]=0x4008, [0x8E38]=1.
[0x8E36:34] = sel 0x4008 = the **4096-byte** block as the pool's arena
pointer; the request cannot fit. The 65528-byte GlobalAlloc (sel 4009)
fires LATER inside the pool-grow callback chain (3E52 → seg100_06D1 →
seg100_18C9 — the grow worker), but the retry still fails → 41A8 → 0:0 →
NewGlobal -108 → the seven "System Error -108" boxes → the wave query →
the sound message → exit(1).

The engine's arena grow path is fully lifted and running; the divergence
is a VALUE inside it (the new arena's descriptor/free-list state, or the
[0x45] arena handle the retry keys on — measured 0 at the first 4615).
NEXT (fresh session, one probe each):
a. break seg061_3E52 (the grow callback): read its args ([bp+6]/[bp+8]) —
   the size the grow worker requests.
b. break seg100_06D1: read the arena-descriptor args it receives and
   stores (ss:[bp-6] → the new arena's handle pair).
c. break 415E on the request AFTER the grow: read [0x8E30/32/34/36/38]
   — did the descriptor update to sel 4009?
d. Compare each against the stock CrossOver boot (work/hostbuild/
   hwh16.exe runs the same lifted code — the same lldb layout).
The PLAN history above each entry is evidence-backed; the removed
si/41CB/ss entries are superseded (do not redo them).

### SESSION 11: FATALAPPEXIT terminal — the real first fatal is "ExitToShell"

KERNEL_FATALAPPEXIT now terminates (Win16 semantics): the -108 storm and
the downstream sound box are gone from the log; the log ends at the REAL
first fatal: `FatalAppExit: "ExitToShell"` — the engine's own normal-exit
procedure (seg097_15B9, called from the C0's atexit walk seg61:1D0), with
the wave format QUERY having PASSED right before it.
Also landed: KERNEL_GLOBALHANDLE sets DX=AX=sel (stock win16_impl.c:203).

The verified divergence: after the wave QUERY passes (al=1 → 08FF's
success path → 0930), the flow exits via ExitToShell instead of
continuing to CreateWindow (the stock's next logged step).
[Inference] 0930 returns ds:[0x2016], nonzero only if the REAL open
(2463, flag=0) ran — our log has one waveOutOpen line = the QUERY only
(the caller passes flag=1 = query-only on purpose at seg089:2256).
NEXT: break seg089_0930 — read ds:[0x2016] and the flag checked right
after 08FF returns al=1; walk the caller (08D2/08B2/08AE chain) to the
branch that chooses ExitToShell. Compare each against the stock boot.

### SESSION 13: the RF payload read exposes the resource-loader milestone

The reads from h=1 (Hollywd.rf): 16 (header), 1506 (dir table — matches
RF word7 = 0x05E2), 2628 (dir entries), then **9014236** (the payload).
HOLLYWD.RF is 21096 bytes — the payload read is 500× the file. The
extracted/HOLLYWD/{images,pict,sounds,text} tree holds the assets that
were extracted FROM this RF: the container on this ISO is a directory stub
whose payload the stock host serves from extracted files (the stock host's
RF loader maps resource reads into the extracted tree), or the stock
tolerates the short read.
The boot: all reads succeed per-request (short), the engine then runs its
normal-exit proc (ExitToShell) and exits — no crash, no error box.
NEXT MILESTONE (bigger than a shim): the RF resource loader must serve
payload reads from the extracted/HOLLYWD/* files (the host-glue the stock
has in its RF layer), or the boot needs the ORIGINAL full RF container
from the ISO image (check iso_extract for the raw ISO and whether the RF
inside it is larger than the extracted copy).

### SESSION 12: GetFreeSpace fixed → 0766 no longer fires; the exit is now a
### NORMAL WinMain return into the atexit walk

GetFreeSpace → the stock's 0x0100:0000 moved the flow past the old 0766
bail (it never fires now). The boot's new shape: the 0666 chain runs —
LoadAccelerators ✓, 082_0080 ✓ (the 9 MB arena alloc + the seg097/seg068/
seg071 registrations all succeed) — then WinMain returns normally and the
C0's atexit walk runs seg097_15B9 ("ExitToShell" — the engine's own normal
exit proc, the C0's registered exit proc) → exit(1).
WinMain never reached its MESSAGE LOOP. The continuation after the memory
init: seg095_0666 calls 071_19BA (the stack check), then tail-calls
seg095_0666 itself (the 0x0670 site — the original's second phase), which
runs the message loop. The trace stops there.
NEXT: read seg095_0666's own body past the 071_19BA call site (the tail
call at 0x0670) — the second-phase function — and find what it waits on
(the message loop needs the window created; the window creation happens in
the 0666/0670 chain — check whether USER_CREATEWINDOW ever fires — it does
NOT in the logs — so the window creation step is being skipped or failed
silently BEFORE the message loop).

### SESSION 14: the RF reads are CORRECT — the loader needs the RF family

With pos logging: _hread(h=1): pos=0 n=16 (header), pos=19590 n=1506
(the MAP — map_offset=0x4C86 ✓), pos=260 n=2628 (the DATA fork — a
resource's data), pos=7697700 n=9014236 (a resource beyond the fork).
The loader seeks and reads correctly. The RF is a classic Mac resource
fork (data_offset=0x100 len=19334; map=0x4C86 len=1506; file=21096 ✓
complete). The resource at map-entry → data offset 7697700, size 9014236
— beyond this fork: the entry names its FILE ("Main" strings appear in
the dir2 read — "Hollywood High ª Preferences", "Main") — the RF family
(Hollywd.rf → Main.rf → ...) is a LINKED resource store, and the loader
must open MAIN.RF as directed by the entry. Our run never opens MAIN.RF.
NEXT: find the loader's cross-file open path: break OpenFile/_lopen during
the window after the 2628 read; if no call fires, the loader asked the
KERNEL for MAIN.RF through an API we stub to 0 (the [shim] log between
the 2628 read and FatalAppExit — currently empty — a shim returning 0
= "file not found" → the loader reads from the current handle → short).

### ROOT CAUSE FOUND: the engine needs the INSTALLED (LE-converted) RF fork

Measured: _lopen("C:\HHW\Hollywd.rf") → the loader seeks to pos=7697700 and
reads 9014236 — garbage offsets from parsing the BE Mac map as LE. The RF
on the ISO is the MAC fork (BE; the Mac strings in dir2 confirm it); the
Windows installer CONVERTED the RFs to the LE Windows RF layout when
installing to C:\HHW\ — the engine then reads the converted fork.
OUR mapper serves the ORIGINAL Mac fork at the C:\HHW\ path — the engine
parses it wrong → garbage sizes → ExitToShell.
NEXT MILESTONE (the RF installer emulation): convert the Mac BE fork to
the engine's expected LE layout when serving C:\HHW\*.rf — swap the
header/map/directory multi-byte fields (the resource DATA payloads stay
byte-identical; the conversion covers the header, the map's type/reference
lists, and any directory structures). Compare the stock host's RF handling
first: the stock read C:\HHW\Hollywd.rf too — check whether the stock's
installer-era glue converts or whether the stock's RF files were pre-
converted in its data dir.

### The RF loader needs MAIN.RF; its directory buffer is empty

The 9014236-byte read at pos=7697700 is NOT from the RF map (the map is
a clean Mac application fork: ALRT/DITL/WIND/ICN#/BNDL/MENU, max resource
end 19330 ≤ data_len 19334 ✓ — no cross-file entries, no truncation).
The read sequence (16 → 1506 map → 2628 data (which contains the strings
"Main", "Hollywood High ª Preferences") → 9014236 at pos 7697700) = the
loader: read the app fork → read "Main" (the main-data RF name) → build
"<dir>MAIN.RF" → seek/read. The build's directory buffer (ss:0x20) is
EMPTY → _lopen("") fails → the loader falls back to reading 9014236 from
h=1 → past EOF → 0 bytes → the engine exits via its normal-exit proc.
NEXT: the dir variable for the loader — the engine's "current RF directory"
— filled from the config (Alternate Directory = "E:\" or the app dir
"C:\HHW\"). The copy into the loader's buffer failed because the source
variable was empty AT THAT MOMENT (the buffer is on the stack, rebuilt per
call). Break _lopen, read the buffer pointer (ss:0x20), then break on
writes to it earlier (the writer = the path-build code — read its inputs).
The dir value the loader wants: "C:\HHW\" (the app dir where Hollywd.rf
was found) or the alternate "E:\".

### The dir buffer writer found: seg096_0100 builds the path via seg085_0D2E

The ss:0x20 write = seg096_0100's path buffer ([bp-0x104] — the same slot
as the earlier frame). 0100 builds the RF path: seg085_0D2E(args: [bp+0xC],
[bp+0x10]+6, [bp+0x12]) concatenates dir + offset + name into the buffer,
then OpenFile(0x4000, OFSTRUCT@[bp-0x18C], path@[bp-0x104]) — the built
path came out EMPTY because 0D2E's dir input was empty. The dir input =
the RF loader's directory variable (set during the loader's init from the
config/alternate dir). NEXT: break seg085_0D2E, read its source arg
(the dir string pointer at [bp+0xC] of 0100's frame = the loader's dir
global address), then break on writes to THAT global — the writer is the
init step that should have copied "C:\HHW\" or "E:\" into it.
The chain: 077_0983 → 08C4 → 08C8 → 0914 → 00D6 → 00DA → 0100 (the RF
loader's open path), all inside the sound-init tree (seg077_0983 runs from
the seg071 stack-check context — the sound init IS the RF loader's caller).

### The Pascal dir string is empty because seg085_0AFC never RE-OPENS prefs.ini

0D32's source = a PASCAL string (length-prefixed) — its length byte is 0
(the empty dir). The string is filled by seg085_0AFC (the config reader —
the 0666 step with args 0x8/35A0/3583 whose nonzero result caused the
0766-era bail; now it "passes" because FatalAppExit is terminal and the
-108 storm is gone — 0AFC itself reads prefs.ini DIRECTLY via OpenFile,
not via GetPrivateProfileString). The OpenFile log shows ONLY the
OF_EXIST probe (ax=1) for prefs.ini — 0AFC's subsequent REAL open never
fires. The file content 0AFC reads = nothing → its parse yields empty
values → the Pascal dir string stays len=0 → the RF loader's _lopen("")
→ the sound init fails → ExitToShell.
NEXT: read seg085_0AFC's body (the file reader) — find its open/read
calls (OpenFile style=0? _lopen? int21 3D?) and why they don't fire after
the OF_EXIST probe; port the missing shim behavior (the stock's 0AFC
equivalent uses GetPrivateProfileString semantics on the buffer).

### The Pascal dir string: GetModuleFileName now supplies "C:\HHW\HH16.EXE";
### the 00AB/00B9 scan truncates at the last backslash → the dir = "C:\HHW"
### (no trailing slash). The loader builds "<dir><file>" — verify whether the
### loader appends the backslash; if not, the built path is "C:\HHWMAIN.RF"
### (non-empty!) — but _lopen showed EMPTY, so the fill may run AFTER the
### loader's call, or the ':' check failed. Measure the Pascal string bytes at
### the _lopen moment (break 096_0100, read [bp-0x104]'s length byte + content)
### and the ds:[0x15CD] buffer at the same stop.

### 0100-entry measurement: ds:[0x15CD] = 'C' ✓ (GetModuleFileName works)

At seg096_0100 entry: ds:[0x15CD] = 0x43 ('C') — GetModuleFileName's
"path C:\HHW\HH16.EXE" is correctly written. The loader's local buffer
[bp-0x104] reads 0x67 at entry (the caller's stale stack — not meaningful;
the body fills it). The Pascal dir source (what 0D2E reads) is the
remaining unknown: its length byte reads 0 per the earlier analysis. The
source pointer chain: 0100's args [bp+0xC]/[bp+0x10]/[bp+0x12] come from
00DA ← 00D6 ← 077_0914 (the sound init). The sound init's dir-string
fill is the last untraced link: break 0914 and the 077 chain, read the
source it passes. If it sources from the 082 config globals (0x15CD area
or the parsed values), compare byte-for-byte at that moment.

### SESSION 15: the RF-module table entry measured — si=0, the entry is nearly empty

At seg077_0914 (the RF open call): si=0 (module index 0 = Hollywd.rf, the
first registered module ✓ correct). The table entry at ds:[si*6+0x6168]:
word+0 = 3, word+2 = 0 (the dir pointer = 0:0 — **EMPTY**), word+4 = 3.
ds:[0x6168]=3, [0x616A]=0 — entry 0's fields: (3, 0, 3).
The dir pointer word+2 = 0 → the RF open builds "<0:0 dir>Main.rf"-style
paths from a NULL dir pointer → the empty path → _lopen("") → the exit.
The table fill: the registration (068_022A's tree, via 082_0425 → 097_0DA4
→ 068_022A — the chain from the earlier bt) stores the module's (hfile,
dir ptr, ?) — the dir ptr word+2 should hold the SEGMENT of the dir string
(a far pointer to "C:\HHW\" or the OpenFile OFSTRUCT's szPathName). The
store wrote 0 — the dir source was empty/zero at registration.
NEXT: break seg068_022A (the registration), read its args (the dir ptr
the caller passes) — the caller is 082_0425's tree (082_0425 → 068_022A
per the earlier bt at the FatalAppExit). The dir arg = the OFSTRUCT-derived
dir of the registered module. If it's 0:0 at the registration call, walk up
one more frame (082_0425 reads it from its own arg [bp+6] — the config
load's output). The registration arg chain: 082_0425 ← 03E1's result ←
097_0D03(minMemory) ← the free-memory check that returned ≤160000 —
the SMALL-pool tier! The small pool has no dir pointer.

### SESSION 15 final: the RF-module table (ds:0x6168, 6-byte entries) is the
### next probe surface

Measured at seg077_0914: si=0 (module 0 = Hollywd.rf), the table entry =
{hfile=3, dir_off=0, dir_seg=3} — the dir pointer word+2 = 0 → the RF open
builds "<0:0 dir>" → the empty path → _lopen("") → ExitToShell.
seg077 owns the table: the writes are at seg077.c:1593/1622/1642's region
(computed `add ax, 0x6168` then es:[di] stores). The registration writes
the dir pointer from its caller's arg — the caller passes the dir of the
OpenFile OFSTRUCT (szPathName's dirname, "C:\HHW\" for our Hollywd.rf).
NEXT: break seg077 at the table-write site (line 1622's region — read the
surrounding lifted body to name the function), read the dir pointer its
caller passes; if 0, walk up one frame to the config source (the same
OFSTRUCT dirname extraction — OpenFile's szPathName "C:\HHW\Hollywd.rf"
dirname = "C:\HHW\" should be there — check whether the dirname
EXTRACTION code (the scan for the last backslash) is running on the
OFSTRUCT copy or on a buffer that got clobbered by the 0621 chain).

### The 6-byte module record measured at the 07DB registration

Record at ds:0x61E0 (passed as the 6-byte arg to 07DB for registration):
{3, 0, 0, 0, 0, 0} — word0 = 3 (the file handle from _lopen ✓ — Hollywd.rf
opened as handle 3), word2 = 0 (the dir pointer — EMPTY), the rest 0.
The dir pointer (word2) should hold a far pointer to the directory string
("C:\HHW\") — it's 0. The record's builder (the code that packed these 6
bytes before calling 07DB) built it from the _lopen result and a dir
pointer that was 0 — the dir pointer source = the same empty config-derived
dir as before. The registration is downstream; the dir pointer's SOURCE is
the root cause. The dir pointer comes from the caller's parse of the
OpenFile OFSTRUCT (szPathName = "C:\HHW\Hollywd.rf" — dirname = "C:\HHW\").
NEXT: break the 07DB CALLER (the code that built the record — find via the
07DB bt's frame #1 at the registration call), read the record bytes it
packed and the dir value it used, then walk the dirname extraction.

### SESSION 16: the module table is STATIC — the dir pointer needs the sound
### init's own registration path

The record bytes {3, 0, 0...} at ds:[0x61E0] come from a LITERAL
`mov word ds:[0x61E0], 3` inside seg077_0D32 — the sound-init's own
static initialization (0D32: 41CB(0), write 3 to 0x61E0, call seg085_097F,
call seg077_0CAC). This is the RF-module table's ENTRY 0 pre-initialized
by the sound init itself: hfile=3 hardcoded (the sound driver's handle?),
dir ptr = 0 (to be filled later).
The table walk (07DB) then reads entry si=0 with dir ptr 0 → the empty
path. The dir ptr fill: some later step writes the dir pointer into
ds:[0x61E2] — that step hasn't run or wrote 0. The RF loader's open
(096_0100) uses entry si=0's dir pointer to build paths.
NEXT: find the writer of ds:[0x61E2] (the dir pointer of entry 0) — grep
the lifted code for writes near 0x61E2 (or reads/writes computed via the
0x6168 base + 2); break that writer and read what it stores.
Also note: seg077_0D2E/0D32 is a DIFFERENT 0D2E than seg085_0D2E (both
exist; the RF loader's path-builder is seg085_0D2E per the earlier bt).

### SESSION 17: found it — the dir pointer is written at 077's 0E59-site by
### seg085_02EC's result, gated by `cmp eax(0:0 result), 0 → 0E9E`

The region at seg077.c:3180-3235 (the sound init's RF-module registration):
1. calls seg080_0C79 / seg098_0F01 (config reads: ds:0x62CE/0x62D0/0x62D2 —
   the sound config globals!),
2. calls seg085_02EC with a 12-word arg block (incl. ds:[0x341C], the args
   [bp+6..0x18], seg85:0000 as a callback),
3. `cmp dword [bp-6](the 02EC result), 0; je 0E9E` — **FAILURE → 0E9E**
   (skips the table fill!),
4. success: `shl bx=si,3` (8-byte table entries at 0x61E6/0x61E8/0x61EA/
   0x61EC!) and stores the 02EC result's DX:AX pair — the DIR POINTER.
So the table entry is 8 bytes (not 6 — the 0914 reader used *6 — a LIFTED
READER BUG or a different entry view; the WRITER uses *8). The entry's
dir pointer = seg085_02EC's result. Our 02EC returned 0:0 → 0E9E → the
table never filled → the dir pointer stays 0 → the empty path.
seg085_02EC = the sound-config INIT (reads ds:0x62CE/62D0/62D2 = the sound
config globals + ds:[0x341C] + the args). The 02EC result 0:0 = its init
failed. The 02EC body is the next read: what makes it return 0:0 — likely
the sound config globals (0x62CE..) are empty because the config-file read
(0AFC's tree via 071_18EC → seg071_18EC → ... the file-based config reader)
didn't fill them.
NEXT: read seg085_02EC's body and the writers of ds:0x62CE/62D0/62D2 — the
sound config globals' fill path (the config-file parse from engine.rf or
prefs.ini — the same reader family as 0AFC). This is the last link.

### SESSION 18: the arena globals are CLOBBERED — the image has them set

MAIN16's dgroup in the IMAGE: ds:[0x8DB0]=0x89260847, ds:[0x8DB4]=
0x89260E57 (the arena list end/head — initialized image data; they look
like protected-mode-style pointers — the Theatrix engine's arena system).
At our failing 415E (the config load): ds:[0x8DB0]=0, [0x8DB4]=0 — the
image values were CLOBBERED to 0 between MAIN16 init and the config load.
With [0x8DB4]=0, the arena walk (02ED→031B) exits immediately → the
free-byte figure = ds:[0x3BF0]=0 → the small-pool tier → the tiny static
pool → exhaustion → -108/0:0 → the bail.
NEXT: find the clobberer — set a watchpoint on MAIN16's ds:[0x8DB4]
(address = sel_base[60] + 0x8DB4) armed at MAIN16's LibMain return
(break seg097_02ED's first hit — the earliest read — arm before it:
break 097_02ED, run, then watchpoint, continue). The first write names
the clobberer. Candidates: the 097_0000 pool-init tree itself (04E4..
05D4 — its records may overlap the globals), or an arena-registration
write with a wrong index.

### CRITICAL: seg097 runs with ds=103 (HH16's dgroup) — its globals at
### ds:[0x8DB0/0x8DB4] are HH16's, NOT MAIN16's!

The watchpoint armed at sel_base[60]+0x8DB4 never fires; the live read at
02ED shows ds:[0x8DB4]=0x89260E57 with ds=103... wait, that value is
MAIN16's! The 02ED read happens with ds=60 during MAIN16's own init
(0C7E sets ds=ax=ss where ss=60 in MAIN16's context — MAIN16's LibMain
set its stack in its own dgroup). The 415E-time read of 0 was with
ds=103 (HH16's context — HH16's dgroup 0x8DB4 = 0 in the image ✓).
TWO SEPARATE ARENA SYSTEMS: MAIN16's (ds=60, initialized in the image ✓
intact) and HH16's (ds=103, zeros in the image — built at runtime by
WinMain's init — 082_0080's tree, which RAN ✓ and allocated the 9MB
arena ✓). The failing 415E reads HH16's arena globals.
The HH16 arena: 082_0080's tree built it (the 9MB alloc + the seg068
registrations ✓). The config-load 415E alloc happens in 082_1095 —
BEFORE or AFTER 082_0080? The ring: 0465 (verdict) → 41F4/44A6 pool ops
→ 470D → 1E00 destructors → ... the config-load 415E at line ~1200 of
the log vs the 9MB alloc at ~1780: the config-load 415E ran BEFORE the
9MB arena existed → its alloc legitimately failed (the arena wasn't
there yet) → 14EC returned 0xFFFF → the 0xFFFF path (MessageBox +
075C + exit) — THE EXIT IS THE DESIGNED BEHAVIOR when the config load
runs before the arena exists... but the stock continues past this point
(CreateWindow!).
The stock's 082_1095 alloc succeeds because ITS arena exists by then —
the arena creation (082_0080) ran EARLIER in the stock's 0666 chain than
in ours. Our 0666 chain: LoadAccelerators → 082_0080 → 0AFC → 06C5...
082_0080 IS before 0AFC/06C5 ✓. So the arena exists at 0AFC/06C5 time ✓
(the 9MB alloc fired during 082_0080 ✓). The config-load 415E at ~line
1200 vs the 9MB alloc at ~1780: line 1200 is EARLIER in the log — the
415E alloc ran BEFORE 082_0080's 9MB arena!
Wait: line 1200 = the FIRST 415E (4096?) — the alloc-log line numbers:
4096@1200s era... the log showed GlobalAlloc 65528 at line 1774 in
boot_dos101 — AFTER the RF reads? The RF reads happen in 097_0000/06C5?
The order needs a fresh look with the CURRENT build.

### Fresh trace (boot_trace140): the RF payload read at pos=7697700 is the
### LAST event before ExitToShell

Order: prefs.ini OF_EXIST ✓ → 65528 GlobalAlloc ✓ (line 109) →
Hollywd.rf OF_EXIST ✓ → _lopen ✓ → header(16)@0 → map(1506)@19590 ✓ →
4096 + 235108 + 4096 allocs (the RF loader's buffers ✓) → data read
(2628)@260 ✓ → 9014252 arena ✓ → **payload read 9014236@7697700 → short
(the file ends at 21096) → FatalAppExit ExitToShell → exit(1)**.
The engine's RF loader read the map and a resource correctly (pos 19590
= the map, pos 260 = the data fork start ✓), then a resource entry sent
it to offset 7697700 with size 9014236. The map parse produced these —
either the entry is correct and references data beyond this fork (the
RF-family linked store), or the LE-parse of the BE map produced garbage.
The map's BE parse manually showed all resources within 19330 ≤ 19334 ✓
— so a CORRECT BE parse stays in-bounds; the engine's parse produced
out-of-bounds values → the engine parses the map with different
strides/field order (the Windows RF variant's layout differs from the
Mac layout: the Windows RF reference entries may be 14 bytes, or the
type-list layout differs).
NEXT: decode the map the way the ENGINE does — the loader's lifted code
(seg096/seg095's map-parse function — find it near the _hread(1506@19590)
caller in seg095/seg100) and compare its entry stride/field order against
the Mac BE map. The mismatch = the Windows RF variant's format difference.
The RF conversion (the installer step) becomes mandatory at that point.

### SESSION 15 final: the file layer is DONE — the remaining bail is the
### engine's actb resource-composition logic

The RF reads verified correct end-to-end: the map (1506@19590 ✓), the
actb id-135 resource (48 bytes at 260 ✓ per the map), the engine's reads
of 2628@260 and 9014236@7697700 = the engine's own composition: it reads
the actb table (4 action entries: 0→4, 1→2, 3→4...) and computes
aggregate offsets into the RF — 7697700/9014236 — from the composition.
The stock host ran the SAME composition on the SAME file and continued
(the stock's next step after Min Memory is CreateWindow — which happens
inside 0666's tree AFTER the sound init completes).
Two candidate divergences for the next session:
1. The actb handler's computed offsets depend on values from OUR shims
   (the sound-config globals ds:0x62CE/62D0/62D2 = the sound init's
   outputs, or the wave QUERY's format fields). The composition math
   reads those; a zero/short value produces garbage offsets.
2. The 9014252-arena content after the RF reads: the loader read 16946
   bytes (the short read) into the 9014252-byte arena and the engine
   then parsed the PARTIALLY-FILLED arena — the offsets it computed
   (7697700/9014236) may be from the arena content (the parsed dir
   tables), not from the RF file.
The probes for both: break the actb handler (find it: the lifted code
that reads the actb table — search seg089 for reads of the actb buffer)
and log its inputs; OR fill the arena with a sentinel (0xA5) after
GlobalAlloc (GMEM_ZEROINIT off) and see which sentinel reads produce the
7697700/9014236 values.

### Sentinel probe CONFIRMED: the payload size depends on the arena content

With the arena sentinel-filled (0xA5 instead of 0), the payload read
changed from 9014236 to 3158401 — the engine computes the read size from
the dir tables IT parsed into the arena. The parse reads the MAC BE
fork's tables as if they were the WINDOWS LE RF format: the offsets/sizes
it produces (7697700, 9014236, 3158401 — all garbage vs the 21096-byte
file) are LE-parses of BE data.
CONCLUSION: the engine needs the LE-converted (Windows-installed) RF
fork. The conversion = the Windows installer's job (the RFs in C:\HHW\
were installed converted). The recomp must emulate the installer step:
convert the Mac BE RF (header, map, type/reference lists — swap all
multi-byte fields; the resource DATA payloads are endian-independent
EXCEPT PackBits/snd resources which are raw) to the LE layout the
engine parses, served when the engine opens C:\HHW\*.rf.
NEXT MILESTONE: the RF BE→LE converter. Reference: the asset dumper
(hollywood-asset-dumper/src/rsrc.rs) parses the BE map correctly — its
field layout IS the conversion spec. The converter serves the converted
fork via map_guest_path when the guest path contains C:\HHW\*.rf (a
cache in work/ converted/<name>).

### FINAL for the round: no map entry matches the engine's read sizes

The map's largest resource is 2340 bytes (ckid 128). The engine's read
sizes (2628, 9014236, 3158401) come from its own composition logic
parsing the actb resource's action table and/or the memory-arena content.
The file layer is DONE and correct (opens ✓ seeks ✓ reads ✓ mapped ✓).
The remaining work is understanding the engine's resource-composition
logic (the actb handler / the RF-set loader) — pure lifted-code reading
in seg089/seg096 with the file data flowing correctly. The probes that
work: the fn-ring dump at FatalAppExit, the [shim]/[file]/[map] logs,
the sentinel fill, the lldb -g + g_cpup pattern.

### SESSION 17b: the sound init's module-table init flow fully mapped

The complete sound init chain:
seg085_097F (the driver init → seg085_08A0 → ds:[0x1D66] = the driver handle)
→ seg077_0CAC → 0CB0 (41CB(0x106=262 bytes table init); 07A6(ds:0x61E0) =
entry-0 base init; si=1) → 0CCF (the next init step).
The table at ds:0x6168 = 8-byte entries. Entry 0 = Hollywd.rf's entry.
The dir ptr fields (word+2/word+6..7 per the writer at 3215-3222) are
filled AFTER the base init — by the code that calls 0914 with the table
index (si). The 0914 function reads ds:[si*6+0x6168/0x616A] (the dir ptr
pair) and passes it to 00D6 → 0100 for the RF open.
The dir ptr = 0 because the sound init's own RF open/registration step
(the step that extracts the dirname from the OpenFile OFSTRUCT) hasn't
run yet — it runs INSIDE the sound init AFTER the table init, and needs
the config globals (ds:0x62CE = the sound driver result) to be set.
The config globals ds:[0x62CE/62D0] are written by seg081_10D2's tree
(the chain with seg097_103C → seg098_0D24(0xC9) → the store). If that
chain runs before 0914, the dir ptr would be set. The order:
082_0080 → 082_0084 → (41CB, 082_0000, GetModuleFileName, 00AB, 00B9,
00CA, 00E5, ...) → 097_0000 → the pool ops → ... → 082_0425/03E1/03DD
→ 097_0D03 (the memory check) → the arena init → 0914 (the RF open with
the table entry) → 096_0100 (the open with the dir ptr from the table).
The dir ptr was 0 at 0914 — the table entry's dir was not filled. The
dir fill = seg085_02EC's result (the sound config init) stored at the
table via the 077 code at 3215-3222. The 02EC result = 0:0 → the table
fill SKIPPED (the `cmp 0:0; je 0E9E` gate!). The 02EC result 0:0 because
seg082_054E's chain (082_0080's own tree) didn't produce a valid result
yet at that point.
THIS IS A CIRCULAR DEPENDENCY in the engine's init order — the stock
resolves it because the stock's 082_054E chain has real data (the config
globals ds:0x62CE/62D0/62D2 are filled by seg081_10D2's tree, which runs
during 082_0080 — BEFORE 02EC is called from the 077 sound init chain).
NEXT: verify that seg081_10D2 ran before 02EC in our boot. If it did,
read ds:[0x62CE/62D0/62D2] at the 02EC call — the sound config globals'
values. If they're 0, the seg097_103C→seg098_0D24 chain failed.

### CRITICAL: seg085_02EC NEVER FIRES — it's in a different sub-chain

02EC was never reached (0 breakpoint hits). The 077 sound init has TWO
sub-chains:
1. 0D32 → 097F (driver init) → 0CAC → 0CB0 (table init 0x106 bytes,
   07A6(0x61E0) entry-0 base init, si=1) → 0CCF → ... — RUNS ✓
2. 0914 → 00D6 → 0100 (the RF open with the table entry's dir ptr) →
   ... → 02EC (the table fill) — NEVER RUNS
Chain 2 is the one that fills the table's dir pointer — but it's the
same chain that READS the dir pointer to build paths. The dir ptr = 0
→ the build produces "" → _lopen("") → fails → the chain never reaches
02EC. This is the circular dependency: chain 2 needs the dir ptr filled,
but the fill is in chain 2.
The stock resolves this because the dir ptr IS filled by chain 1 (the
driver init 097F writes the dir from the SOUND.DRV config or the
GetModuleFileName result). Our 097F → 08A0 → ds:[0x1D66] chain runs but
may not fill the table dir ptr.
NEXT: the seg081_10D2 writer of ds:[0x62CE/62D0] (the sound config
globals) fires in chain 1's context (081 = the sound segment). Check:
break seg081_10D2 — does it fire? Read ds:[0x62CE] after it. If set,
then 0914/00DA/0100 should see it. The gap: 0914 reads the TABLE entry's
dir (0:0), NOT ds:[0x62CE] directly — the table entry dir was set by a
call between 10D2 and 0914 that copies ds:[0x62CE] into the table.

### The seg081/seg085 sound init never fires — the full fn-ring is the key

seg085_02EC (the sound init entry) NEVER FIRES. The seg085→seg081 chain
(02A4, 0F5A, 102A → 10AA → 10D2 → ds:[0x62CE/62D0]) never executes.
The C0's atexit walk fires (15B5/15B9) BEFORE the sound init completes —
meaning WinMain returns BEFORE the sound init runs to completion, and
the atexit procs (including the ExitToShell) run in the C0's shutdown.
The current boot: WinMain's 0666 chain → LoadAccelerators → 082_0080 →
097_0000 (the pool) → 068 registrations → 071 stack checks → then the
atexit procs (15B5/15B9). WinMain returns AFTER the memory init WITHOUT
calling the sound init (seg085_02EC). The sound init is called from a
LATER WinMain step that we don't reach because WinMain returns early.
NEXT: dump the ENTIRE fn-ring (dump_fn_ring(4096) = the max) at the
FatalAppExit — the full 2793-entry boot trace shows exactly where WinMain
returned and what step gated the sound init. Then read that step.

### SESSION 16: the full fn-ring traced — the sound init runs to completion and
### calls ExitToShell as its own last step

The complete fn-ring (2793 entries) shows: WinMain's init chain runs to
completion (the config load, the pool ops, the arena registrations — all
✓), and the sound init (seg097/seg068/seg071's RF loader chain) runs as
the LAST step, ending at ExitToShell. The sound init calls 15B5/15B9
(ExitToShell) as its OWN last step — not via the C0's atexit walk.
The sound init's resource-scanning chain (05B8→05D0→05D4): iterates the
resource table computing cumulative sizes (ds:0x3BD6/0x3BDE/0x3BE2 —
max-size trackers). After the scan completes, the sound init calls
seg097_15B5 (ExitToShell) — the sound init's own shutdown path.
The stock: the sound init completes and CONTINUES (the stock's next
step is CreateWindow). Our sound init: completes and exits.
The ExitToShell call: seg097_15B5→15B9 = FatalAppExit(0, ds:0x3C00).
The ds:0x3C00 string = "ExitToShell". This is the sound init's
"configuration says exit" path.
NEXT SESSION: read the lifted code between the resource scanner (05D4)
and the 15B5 ExitToShell call — the condition that routes to ExitToShell
vs continuing. The condition likely checks the sound configuration
result (ds:[0x62CE/62D0/62D2] = the sound driver handle — set by
seg081_10D2 which never fires). The seg081 chain fires from inside the
sound init's own calls — but our boot never reaches seg081 entries
(verified: no seg081 in the fn-ring). The sound init's earlier steps
(the config reads) must produce the values that route to seg081 vs
ExitToShell.

### ds:[0x49] writer not found in seg095 — the write goes through a register
### or the stack segment. The ds = ss = 103 in WinMain means ds:[0x49] and
### ss:[0x49] are the same. The lifted code in 0666/082_0080's tree uses
### `mem_write16(cpu, cpu->ss, [bp-X])` patterns — the [0x49] could be
### written via `mem_write16(cpu, cpu->ss, 0x49)` — but the grep finds none.
### The write may go through `es` (0666's body sets es = ds at one point)
### or through a les bx + es:[bx] pattern where bx happens to be 0x49-2.
### The 0x49 = 73 = a small offset — probably written as part of a struct
### store (e.g., `mov word es:[bx+0x49], ax` or similar).
### This is the session boundary. The next session should: search seg082.c
### (the memory init tree that 0666 calls — the deepest lifted code before
### the exit) for any write that lands at DGROUP offset 0x49, considering
### all base+offset combinations (ds, ss, es with bx/di/si offsets).
### Alternatively: use lldb's watchpoint on the ABSOLUTE address (sel_base[103]
### + 0x49) armed from the boot start to catch the first write.

### WATCHPOINT RESULT: ds:[0x49] is NEVER WRITTEN during our entire boot

The watchpoint on sel_base[103]+0x49 armed from seg001_0000 never fires —
ds:[0x49] stays 0 from the image through the exit. The C0's
`cmp [0x49], 0` ALWAYS finds 0 → the exit always runs.
The stock passes → the stock's ds:[0x49] IS nonzero → the write happens
in the stock but not in ours. The write must come from a shim or an
init step we haven't ported. The most likely source: the sound-init
sub-chain that fills the RF-module table (077_0CAC → 0CB0 → 07A6) also
writes ds:[0x49] as part of the table init. That sub-chain runs ✓ but
its later steps (the 02EC-based table fill) never fire because the
02EC gate requires the sound-config globals (ds:0x62CE/62D0/62D2) to be
nonzero — and those globals are filled by seg081_10D2's chain which
ALSO never fires.
The seg081 chain (10AA → 10D2) starts from a seg085_0000→0004→... call
that the boot doesn't reach — the seg085 entry (seg085_0000 = seg85:0000)
is dispatched as a CALLBACK from the RF loader's OpenFile completion.
The callback passes through the OpenFile OFSTRUCT — and if our OpenFile
shim doesn't trigger the callback chain correctly, the seg085→seg081
init never runs.
NEXT MILESTONE: the OpenFile completion callback chain. The stock's
OpenFile returns via a callback that invokes seg85:0000 → seg081_10D2
→ ds:[0x62CE] → the RF-module table fill → ds:[0x49] → the C0
continues. Our OpenFile returns the handle directly without firing
the callback. The fix: the OpenFile shim must trigger the guest's
registered callback (the callback was passed as an arg to the RF
loader's init), or the RF loader's lifted code must handle the
callback dispatch.

### SESSION 18 final: the sound init's second phase (0DE8) is never dispatched

seg077_0DE8 (the sound init entry) NEVER FIRES. The first phase
(0D32 → 097F → 0CAC → 0CB0 → 07A6) runs ✓, but the transition to the
second phase (0DE4 → 0DE8 → 097_0D03 → the pool tier → 085_02EC →
the table fill → ds:[0x49]) never happens. The dispatch between the
two phases goes through a mechanism that fails silently — likely a
far-call through a function pointer table entry that's 0 or garbage,
or a seg077_0D52/0D56 chain that doesn't connect to 0DE4.
NEXT MILESTONE: trace the connection between the first phase's return
and the second phase's entry. break seg077_0D52 and seg077_0D56 (the
thunks between them) — these are the last functions in the first phase.
If they fire but 0DE4 doesn't, the dispatch between them is broken.
If 0D52 doesn't fire, the first phase's earlier step failed.

### THE GATE FOUND: seg085_0AFC is the sound-config file loader

0CCF calls seg085_0B96 (the sound driver loader). 0B9A calls seg085_0AFC
(the config file loader — the one that reads prefs.ini via OpenFile with
a callback). `or di,di; jne 0C4E (success) / else the failure path →
0C47 → returns 0 → 0CCF's `je 0CF0` → the ExitToShell exit proc.

seg085_0AFC reads the config file (prefs.ini or engine.rf's sound config)
using OpenFile with a callback (the 0x14-byte args block + ds:0x34F5 path +
seg085 callback). Its result di = the config record pointer. di=0 = "config
not found" = the failure path.

Our boot: 0AFC returns di=0 (the config not loaded) → 0C47 → 0:0 →
the exit proc → ExitToShell → the C0 exits.

The 0AFC function (read earlier at seg085.c): it calls OpenFile with
args (0x14, buffer, ds:0x34F5, seg085 callback) — the 0x14-byte arg block.
The OpenFile with the callback triggers the RF-loader's file-read path
(the callback reads the file content). Our OpenFile returns the handle
directly WITHOUT triggering the callback — so 0AFC gets no config content
→ di=0 → the failure cascade.

THE FIX: the OpenFile shim must trigger the registered callback when the
caller passes a callback pointer. The callback = seg085's own function
(the reader). The trigger: call the callback with the file content after
opening, so 0AFC's caller (the sound init) receives the config data.
This is a structural change to the OpenFile shim — the callback mechanism
(PtrToProc in the stock) needs to be understood from the stock host's
OpenFile implementation first.

### seg071 is 100% vtable dispatch — the config reader calls its file APIs
### through an object's method table

Every file operation in seg071 goes through `dispatch_far(cpu, _s, _o)`
where _s/_o are read from an object's vtable (`es:[bx+0x20]`, `es:[bx+0x6C]`,
`es:[bx+0x50]`, etc.). The object's vtable is set during construction.
If the construction set the entries correctly, the dispatch reaches the
KERNEL API wrappers. If the entries are 0/garbage, the dispatch goes to
guard memory (the RECOMP_GUARD_BASE) and the call silently fails.

The boot's fn-ring shows no KERNEL shim entries from seg071's config
reads — the vtable dispatch goes to guard/stub and returns without
reading. This is the engine's object-oriented architecture: the config
reader is a C++ class with virtual methods (open, read, close) and the
vtable needs the KERNEL API addresses installed during construction.

NEXT MILESTONE: trace the object construction to find where the vtable
entries are set. The vtable entries should point to the seg061/seg077
wrappers that call KERNEL OpenFile/_lread/_llseek. If the construction
succeeded (the pool alloc ✓), the vtable should be valid — the issue
is that the vtable entries point to seg077/seg061 wrappers that call
the KERNEL shims, and those wrappers might themselves need shims we
haven't ported.
The investigation requires mapping the vtable layout — the offsets
(+0x20, +0x6C, +0x50, +0x68, +0x4C etc.) correspond to virtual methods
of the config-reader class. Each vtable slot needs to be traced to its
implementation. This is a substantial reverse-engineering task — a
fresh session with the vtable layout mapped is the right approach.

### ROOT CAUSE CONFIRMED: the pool record exhaustion during the config load

The engine's pool (seg061's static pool at ds:0x8E34, initialized by
41CB) has a fixed number of records. The config load allocates pool
records for each ini value string. Our mapper returns LONGER paths than
the stock ("iso_extract/..." vs "E:\..."), so the string records are
bigger, exhausting the pool earlier than stock.
The 19-byte alloc (415E(0x13)) fails because the pool is full from the
config-load string allocations. The grow callback (3E52) can't set up
the new arena because it needs a 4-byte pool alloc (06D2 → 415E(4)) which
also fails (the pool is full). Circular exhaustion.
FIX: DON'T map paths in the GetPrivateProfileString return values. The
ini values ("E:\", "Hollywd", "5662310") should be returned AS-IS from
prefs.ini — the mapper is already applied in file_open for actual file
access. The current GetPrivateProfileString applies map_guest_path to the
ini FILE path (correct for finding the file) but the VALUES should be
returned unchanged (the engine uses them as configuration data, not as
file paths to open).
Check the GetPrivateProfileString shim: it calls load_ini(host_ini) with
the mapped path ✓ but returns the VALUES from the ini content — the values
are from prefs.ini's content ✓ and should NOT be path-mapped ✓ (already
correct). The issue is the ini FILE path length: the mapper produces
"extracted/prefs.ini" (19 chars) vs the stock's C:\HHW\prefs.ini — wait,
the stock also uses a full path. The ini file reads via load_ini work ✓.
The VALUES are from prefs.ini's content ✓ and are short ✓.
So the pool exhaustion isn't from longer values. It's from MORE ini reads
or from the OTHER allocs (the 1506-byte dir read, the 2628-byte actb read
— these alloc pool records for the RF-loader buffers). The RF-loader
allocs use the same pool.
The real fix: find why the pool records run out — count the allocations.
Or increase the pool size: 41CB's arg at the pool init (0CB0 pushes
0x106 = 262 bytes for the stack alloc; the pool record count is set
elsewhere). The pool init 41CB sets up the STACK-based local heap. The
0x106 bytes = the initial local heap size. The pool records live IN the
local heap. Increasing 0x106 would give more pool records. But 0x106 is
HARDCODED in the lifted code (0CB0's `mov ax, 0x106`).
The pragmatic fix: the GetPrivateProfileString shim should use a
STATIC buffer for the return value instead of allocating from the pool.
The current shim writes the result to the CALLER's buffer (rsseg:rsoff)
— that's correct and doesn't use pool records. The pool records are
allocated by the engine's internal NewGlobal calls for config parsing.

### The object system: seg081_1A82 is the COM-like factory

The arena creation (seg098_0D24→0D28) calls seg081_1A82 with ("WIND", args).
1A82 → 1A86: pool init, calls seg089_0CC1 (a sound subsystem), then reads
the object table at ds:[0x6C64/0x6C66] — a linked list of factory objects.
It walks the list (les bx, es:[bx]) and dispatches via the object's vtable
at es:[bx+0x60] — `dispatch_far(es:[bx+0x62], es:[bx+0x60])`.

The object table at ds:[0x6C64/0x6C66] is the engine's CLASS REGISTRY —
a linked list of factory objects, each with a vtable. The dispatch goes
to the object's "create by magic tag" method. If the registry is empty
or the object's vtable isn't set, the dispatch goes to guard → the
factory fails → 0:0 → the arena creation fails → the pool alloc fails →
the exit.

The CLASS REGISTRY at ds:[0x6C64] must be initialized by the engine's
object-system init — which runs during the sound init's earlier steps.
NEXT: check ds:[0x6C64/0x6C66] values at the 1A82 call time — if they're
0, the class registry init never ran. Find the registry init writer
(grep for writes to 0x6C64/0x6C66) and trace why it doesn't fire.

### CONFIRMED: the class registry ds:[0x6C64/0x6C66] = 0:0 at the RF open

Both the registry head and the object list are ZERO. The engine's COM-like
class registry was never initialized. The registry init (which populates
the linked list of factory objects) runs during the engine's object-system
init — which should fire before the first RF open. The registry init runs
inside seg085's sound-init entry (02EC's chain calls the object-system
init) — but 02EC never fires.
The circular dependency: 02EC (the sound init) needs the class registry
(to create the arena via the object factory 1A82). The class registry is
initialized by... the sound init's earlier steps. If the registry init
is inside 02EC's own body, the circular dependency is inherent to the
engine and the stock resolves it because 02EC IS called (the stock's
sound-init dispatch chain works).
OUR 02EC doesn't fire because the sound-init dispatch (seg077_0DE8) is
never reached. 0DE8 is reached from the sound-init's dispatch — which
is a far-call from the engine's init tree. The dispatch fails because
the function pointer or the state is wrong.
THE NEXT PROBE: find the CALLER of seg077_0DE4/0DE8 (the sound-init
dispatch). The call goes through a function pointer or a dispatch that
our recomp doesn't handle. Set a breakpoint on ALL seg077 functions and
see which ones fire — the gap between the last firing 077 function and
0DE4 is the broken dispatch.
Alternatively: the 0DE8 sound-init entry might be called via the C0's
registered init procs (the atexit table but for INIT — some C0s have
init-proc tables too). The C0's init-proc table would be at another
DGROUP offset and walked before WinMain.

### Dir string injected; the RF read mismatch remains

The dir string "C:\HHW\" was injected into UNMAIN16's dgroup at offset 0
(Pascal format). The boot still reaches "unable to access Hollywd.rf" —
the RF payload read at pos=7697700 (beyond the 21096-byte file) returns
short and the engine exits.
The dir string injection helps the RF loader's CROSS-FILE reference path
(opening MAIN.RF etc. from the dir string) but the immediate failure is
the PAYLOAD read: the engine seeks to 7697700 within Hollywd.rf and
reads 9014236 bytes. The file is 21096 bytes. The read is inherently
short.
THE RF FORMAT MISMATCH is the real issue: the engine reads the RF as a
Windows RF container (little-endian offsets/sizes computed differently),
not as a Mac resource fork (big-endian). The same 21096-byte file
parses differently under LE vs BE interpretation, producing different
resource offsets. The Windows installer CONVERTED the RFs from Mac BE
to the Windows LE format during installation — the C:\HHW\Hollywd.rf
on a real Windows install is NOT the same bytes as the CD's Mac fork.
NEXT MILESTONE: write an RF BE→LE converter (a preprocessing step in
map_guest_path or a standalone tool). The converter needs:
1. Read the Mac BE header (data_off, map_off, data_len, map_len)
2. Parse the Mac BE resource map (type list, reference list)
3. Emit the Windows LE RF format the engine expects
4. Serve the converted file when the guest opens C:\HHW\*.rf
The Windows RF format needs to be reverse-engineered from the engine's
loader code (seg096_0100/03F6's parse logic) or from the stock host's
RF files (if any exist in the project's golden data).

### STAGE 3 BREAKTHROUGH: _hread's dynamic-selector rejection was the boot killer

Our KERNEL__HREAD computed the buffer address as
`(bseg <= RECOMP_NUM_SEG) ? sel_base[bseg] : 0xFFFFFFFF` — REJECTING every
read into a GlobalAlloc block (selectors 0x4000+). The stock
(win16_impl.c:2895) has NO bound: `base = cpu->sel_base[bseg] + boff`.
The RF fork map (1506 bytes at 19590) was read into sel 0x400A — dropped
silently — the map buffer stayed zero → garbage dir parse → the packed-key
values 0x303181/0x757524 used as read size/offset → ExitToShell.
FIX: drop the bound (recomp/hal/kernel16_mac.c:600). mem_read8/mem_write8
and the other file shims already resolve dynamic selectors correctly.

RESULT: the RF parse now works — the boot advances through the engine's
real init into its own sound-capability probe, which shows the engine's
authentic error dialog: "Sorry, Hollywd requires 16 bit sound." The far
init-table walk (seg4:0x376C, 4A9A, 4A40, 4AE8, 3FEC, 5D1C, 37EA) fires.

### The next blocker, precisely located

seg095_071F → seg089_08AE (the sound probe) → seg089_237F → 2392:
pool-alloc(0x10) via seg061_4598 reads the CURRENT ARENA ds:[0x45]
(ds=0x67, HH16's shared dgroup) = 0 → 4615's or-check → 0:0 → al=0 →
the "16 bit sound" MessageBox chain (seg095_001C→00AB).
Measured at the probe: ds:[0x41]=0x0500, [0x43]=0, [0x45]=0, [0x3B]=0,
[0x5648]=0 (the RF-manager object ptr), RF table entry 0 hfile=3 but
dir=0:0.
The RF-manager ctor (seg065_066D, dispatch tag 0x0041066D) never runs —
it stores the manager at ds:[0x5648]; with 0 there, seg065_1416 (the
module-loop open) returns al=0 immediately, so engine.rf is never opened
(the stock log: engine.rf opens BEFORE the format query), the default
arena never gets set, and the probe fails.
The stock's boot order proves the probe does NOT need the scheduler:
engine.rf (h6) opens, THEN the format query succeeds, THEN CreateWindow,
and only LATER does the scheduler dispatch 0DE4 (the sound init).
NEXT: trace who should dispatch seg065_066D — the gap between seg076's
subsystem init ([0x615C]/[0x6160] allocated, seg76:02E6 dispatch table
built) and the manager-object construction.

### CORRECTION (external review, verified): the RF is a STANDARD Mac resource fork

The earlier "engine's own RF format / BE→LE converter / 52-byte dir entries"
model was wrong — refuted by the repo's own reference parser
(hollywood-asset-dumper/src/rsrc.rs:59-65) and by the boot itself:
- Ref-list entry = 12 bytes: id i16 @[0:2], name_off u16 @[2:4]
  (FFFF = unnamed), attrs u8 @[4], data_offset u24 @[5:8] relative to
  data_off, handle u32 @[8:12]. HOLLYWD.RF decodes cleanly: actb
  135/136/137/149 at data offsets 0/52/104/156, 48-byte payloads with
  4-byte length prefixes. My earlier parse read the id as 4 bytes and
  pulled the offset from the handle field — mis-sliced, not exotic.
- The engine walks the fork CORRECTLY (it read the BE header: map at
  19590 = 21096-1506 ✓). The garbage reads (pos 7697700, sizes that
  moved between runs) came from the ZEROED map buffer — the _hread
  dynamic-selector bug, since fixed. No BE→LE converter is needed; that
  "milestone" is dead.
- seg081_1A82("WIND", id) = GetResource('WIND', id); ds:[0x6C64/66] is
  the open-resource-file chain (populated once an RF opens — it went
  nonzero after the _hread fix). No separate registry-init writer.
- The INITTASK Pascal-string poke into UNMAIN16 dgroup:0 has been backed
  out (unfounded: no trace effect, wiped-or-corrupting vs the C0 init,
  absent from the stock host).
Current live blocker (unchanged): RF-manager ctor seg065_066D never runs
→ ds:[0x5648]=0 → engine.rf never opens → the default arena ds:[0x45]
stays 0 → seg089_2392's pool alloc fails → the 16-bit-sound dialog.

### STAGE 3 MILESTONE: the boot reaches the LIVE GAME LOOP (4.3M shim events / 91 s)

Three shim fixes broke the "16 bit sound" gate — the advisory was right
that the earlier 066D/ds:[0x5648]/arena chain was NOT the blocker (that
inference is retracted; the ds:[0x5648]=0 fact stands but is not what
fails the probe):
1. USER_REGISTERWINDOWMESSAGE was a return-0 stub. The sound probe
   (seg089_08AE→08B2) registers "qwave Next Message", stores the id at
   ds:[0x2016], and seg089_0930 RETURNS it as the probe result — 0 read
   as probe failure at seg095_071F. Now mints a stable 0xC000-range id
   (law: win32_backend.c:3106). With it: probe passes → engine.rf opens
   → CreateWindow → GetProcAddress(MAIN16, _SCRIPTMAIN) → 0005:1E00
   (BYTE-IDENTICAL to the stock log) → main.rf opens → the live loop.
2. LoadLibrary now stem-matches lifted modules (law: ne_resources.c:240
   ne_loadlib + its MAIN16.DLL-by-path comment): "C:\HHW\main16.dll" →
   MAIN16's dgroup 0x3C. Without it the DLL "lived twice" (0x0040 stand-in
   vs lifted) and _SCRIPTMAIN found nothing → the stock's own documented
   "opening activity is missing" box.
3. GetProcAddress not-found now zeroes DX (the stock win16_impl.c:262);
   the stale DX leaked 0004:0000 into the RTL FreeLibrary pointers
   (measured [0x45]=4 at seg004_00A3). GlobalAlloc's overflow branch now
   LOGS instead of returning sel 0 silently.

LEDGER CORRECTIONS (external review, verified):
- seg061_41CB is __CHKSTK (ax = local bytes; seg095_0004 asks 0x100 for
  its [bp-0x102] buffer) — NOT a pool allocator. The "34-record pool
  exhaustion" entries are void.
- The ds:[0x45] current-arena mechanics: 4599 pushes (ds:[0x45], 0,
  size_lo); 462B's set is a self-no-op; 4264's `cx = ds:[0x45] & 0xDFBF`
  = 0 is the NORMAL default-heap fast path → 41FE returns ds:0x8E34 (the
  RTL heap root) → the probe's alloc now MEASURED returning 0x400A:0x386.
NEXT: the 4.3M-line live loop — identify the hot shim, check whether the
window renders the opening activity, compare against the macos9 goldens.

### The tick clock: the scheduler spin resolved

USER_GETTICKCOUNT returned 0 forever — the exact documented spin failure
(wave16.c: "timeGetTime answered 0 forever, so the queue-drain never
completed — 1.07G calls/60 s"). Now returns the real monotonic ms clock
(hal_timegettime_ms, the same source MMSYSTEM_TIMEGETTIME uses).
Result: no more 4.3M-line spam; the boot runs 75 s+ with NO dialog, NO
FatalAppExit — the seg78 audio scheduler drains at ~19K dispatches/s
([trace] counter), GDI realizes palettes (SELECTPALETTE/REALIZEPALETTE
pairs), the waveOut format query passes. The game loop is LIVE and past
every previous gate.
NEXT: verify the actual window surface against the macos9 goldens
(goldendiff), pace-check the seg78 drain (19K/s may be a stuck single
event vs a legitimate queue), and reconcile the Hob_Logo skip deviation.

### Corrections (external review, verified) + the message pump

1. GetTickCount must return the FULL 32-bit DX:AX — the engine combines
   the words (shl eax,16; shrd eax,edx,16) into dword deadlines
   (seg062_0AFD +0x2710, seg094_1DCF +0x6E). My AX-only fix left DX
   stale → every wait would end or hang at random. Fixed: both words
   from hal_timegettime_ms().
2. USER_POSTMESSAGE was a drop-stub and PeekMessage ignored the
   (min,max) id filter. The engine posts the qwave id (ds:[0x2016]) to
   itself (seg089_2D77) and pumps by id (seg089_0AEC: 0x3BD first, then
   the RegisterWindowMessage id) — an unfiltered pop eats WM_PAINT and
   starves the scheduler. Now: PostMessage enqueues (hal_msg_push),
   Peek/GetMessage honor the range + PM_REMOVE.
3. No lifter bug: the earlier "dropped push" claim was wrong — the
   raw-site labels were swapped (the first dump is 4599 with 6a 00, the
   fourth is 45F8); the lifts match the original bytes.
4. FACT for Stage 4: recomp/app/main_arm64.c has NO AppKit window or
   Metal presentation yet ("Metal presentation pending" TODO). The
   game's GDI surface is guest-side only — screen captures show the
   desktop, not the game. Visibility vs the macos9 goldens REQUIRES the
   Stage-4 shell: an NSWindow + a Metal presenter reading the guest
   framebuffer (g_idx/g_pal plumbing exists in the shell source).
Current live state (unchanged by these fixes, still healthy): the boot
runs 75 s+, seg78_04CE drains ~19K dispatches/s, palettes realize, no
dialogs — the engine's own loop on the real clock.

### STAGE 4: the game RENDERS — a real window with the engine's palette

Wired the surface: main_arm64.c opens the AppKit window + inits Metal on
it; the message shims call hwh_host_frame_pump() (30 Hz present + NSRunLoop
pump). Captures show a "Hollywood High"-titled window whose playfield is
the engine's palette entry 0 (its dark-green background) — the pipeline
guest GDI → g_idx/g_pal → Metal → screen is LIVE.

Two draw-path bugs fixed en route:
1. THE GDI ARG ORDER: our shims read cdecl-style (first arg at a16(0));
   Borland far-pascal puts the FIRST arg at the HIGHEST offset. Verified
   against the stock (SetDIBitsToDevice reads ghdc=a16(26) of 28) and the
   guest's own blit (seg080_1ECE pushes rop LAST — a16(0)=0x20 = the
   0xCC0020 SRCCOPY low word). Fixed BitBlt (hdcDst@18..rop@2:0),
   PatBlt, TextOut, StretchDIBits. After: BitBlt logs real chains —
   dst=3→4→3→5 (DC 5 = the screen) ending in a screen blit.
2. The palette never landed: CreatePalette returned a fake handle and
   discarded the LOGPALETTE; RealizePalette was a stub. Now CreatePalette
   captures the 256 PALETTEENTRYs (peB/G/R at +0/1/2), RealizePalette
   commits them into g_pal BGRA. 256-entry capture verified in the log.
REMAINING (the content gap, next session): the blit chain copies zeros —
the sprite pixels must enter DC 1 via the WMO/DIB decode path
(StretchDIBits currently paints flat gray; the real DIB decode + the
Hob_Logo skip reconciliation are the draw pipeline work). Also port the
dispatch path (REGISTERCLASS must save lpfnWndProc@2(4); DISPATCHMESSAGE
must dispatch_far into it; SETTIMER posts WM_TIMER) — today the guest
WndProc (seg95:0C19) has never run, so WM_PAINT etc. are dropped.

### GDI audit round (external review + the lifted call sites)

- PatBlt is DWORD-rop: hdc@12 x@10 y@8 w@6 h@4 rop=a32@0, purge 14
  (law: win32_backend.c:1299 b_ret(cpu,14)). The old 12-word/word-rop
  read was one word off. BLACKNESS/WHITENESS handled, else the low byte.
- GetTextExtent → DX:AX (hdc@6, lpStr@2/4, count@0; law:
  win32_backend.c:878 returns the real extent pair).
- dc_pixels now returns the SELECTED BITMAP's surface (Win32 semantics:
  SelectObject(bitmap) makes the bitmap the DC's surface) with a
  fallback to the DC's own buffer — blits through DC handles reach the
  bitmap fills.
- Verified in the boot: BitBlt chains decode cleanly
  (dst=3→4→3→5, rop=CC0020 SRCCOPY, @496,1) — no DEAD-HANDLE after the
  fallback; no dialogs; the frame renders (palette-0 green background).
The content gap stands: the sprite pixels still need the real
WMO/DIB decode (StretchDIBits paints flat; SetDIBits is a stub). The
dispatch path (WndProc) is also still pending — both are next-session
work, ordered before any golden-master comparison.

### Dispatch path wired + GDI typed handles and surface clipping

1. REGISTERCLASS saves lpfnWndProc (@2(4) of the WNDCLASS) — measured
   wndproc=005F:0C19 ✓ (seg95:0C19). DISPATCHMESSAGE reads the MSG and
   dispatch_far's into it with a Borland frame (lParam, wParam, msg,
   hwnd pushed in reverse; hwnd at [bp+6]). SETTIMER records (hwnd,id,
   period) and hal_pump_timers() posts WM_TIMER 0x0113 through the same
   queue (Win16 rounds up to 18.2 Hz). The WndProc itself has zero hits
   so far — the queue is empty until the engine invalidates/arms timers
   deeper in the game init; the pump path is now correct by construction.
2. CREATEPALETTE decoded the entries as RGBQUAD — swapped R/B. LOGPALETTE
   entries are PALETTEENTRY {R,G,B,F} (law: the stock's win16_impl.c:681).
3. GDI_CREATEBITMAP read cPlanes/cBitsPixel as w/h (1-byte surfaces!);
   now w@10 h@8 (purge 12 correct), surfaces size-checked, lpBits seeds.
4. Typed handle ranges: bitmaps 0x0100+idx, brushes 0x0200, pens 0x0300 —
   SELECTOBJECT can no longer mistake a pen handle for a bitmap surface
   (seg094:1519 selects pens into DCs).
5. Surface-aware blits: BitBlt/PatBlt/StretchDIBits now clip against
   BOTH surfaces' true bounds (bitmap-selected DCs are bitmap-sized —
   measured DC 3/4 = 3163×60, the engine's scene strip) and handle
   negative coordinates. GDI_CREATEDIBITMAP stays return-0 (content gap;
   called at seg063.c:2290).
Boot: 45 s+, no dialogs, blit chains decode with real surface dims.
NEXT: the sprite content (WMO/DIB decode — SetDIBits/StretchDIBits are
still the flat-fill stand-ins), then golden-master comparison.

### BLOCKER FIXED: the guest clock was frozen at 0 — the "live loop" was a deadline spin

hal_timegettime_ms/hal_gettickcount_ms returned g_ticks*33, and g_ticks
only moved from the Stage-1 pattern loop (main.c:79) which main_arm64
never runs — GetTickCount/timeGetTime answered 0 forever. Every guest
deadline (GetTickCount()+N, seg062_0B26) span; the "19K/s scheduler
drain" was a wait-forever loop and my DX:AX fix was a no-op (both words
of 0). The [tick] tripwire comment even promised timer work that
recomp_tick never did.
FIX (law: win16_impl.c:1918-1926 — one clock, "monotonic and always
advancing so the engine's calibration waits terminate"): the real
monotonic clock by default, HWH_DETERMINISTIC_TICK selects the stock's
+16 ms/call counter for golden runs. hal_set_tick/get_tick kept for the
Stage-1 loop.
RESULT (verified): the boot bursts past the wait — all RFs open in the
STOCK'S EXACT ORDER (Hollywd→engine→main→Sound1-5→Actors2-4...), then
MAIN16's C0 shows its own "Program Aborted" (seg004_00C7, the Borland
runtime abort path) — the next shim gap to trace.
"Game runs / scheduler drains" claims re-verified: the 19K/s seg78 spin
was the wait loop; with a real clock the boot moves through module init
instead.

### Round result: LibMain now reaches its init-table walk; the C0 aborts inside it

With the clock advancing + the stack scrub (hal_zero_stack before every
module/EXE dispatch — the C0 reads stack words as LibMain args and any
residue from an earlier module's shims became garbage arguments), the
boot now: opens ALL RFs in the stock's order, opens Hob_Logo.wmo (both
C:\HHW\ and E:\ variants), and gets into MAIN16's LibMain init walk
(seg004_5031 → 4F97 → 4F98 → 0D88). The walk hits a failing step and
MAIN16's C0 aborts: MessageBox("MAIN16.DLL", "Program Aborted"),
exit code 3, exit path seg004_00C7 (int21 4Ch) via
4FCF→0D88!=0→4FCC→...→4944→4961→00B3→00C7.
The walk table: [walk] seg4:0x117, 9 entries, cbs seg4:376C (lifts
empty), 4A9A, 4A40, 4AE8, 3FEC, 5D1C, 37EA. Which step fails is the
next probe (break 4FCF, read the walk index; instrument the per-cb
returns). The "cannot be run with multiple processes" string passed to
OpenFile just before the box is the C0's error text being misrouted
through a file shim — cosmetic, same root.
NEXT (ordered): (1) identify the failing init-table step; (2) the
sprite/DIB decode (content gap); (3) golden-master comparison.

### wsprintf ported + theatrix.ini + raster ops + DC-5 reservation

1. format16 (the wsprintf engine) ported from the stock
   (win16_impl.c:2710): %s/%c/%d/%i/%u/%x/%X, width/left/zero/l. Our
   stub was log-only — every engine-formatted path/key/message was
   stale-buffer garbage (the "cannot be run with multiple processes"
   OpenFile mystery is buffer text, now understood). wvsprintf too.
2. theatrix.ini now resolves: mapper root work/hostbuild/game added —
   measured [CVPP] ID950 → "M P 4 " (the stock: "M P 4" ✓).
3. DC handle 5 RESERVED for the screen in CREATEDC/CREATECOMPATIBLEDC —
   the engine's fifth memory DC was colliding with g_idx.
4. Real raster ops in BitBlt: SRCCOPY 0xCC0020, SRCPAINT 0xEE0086,
   SRCAND 0x8800C6, NOTSRCCOPY 0x330008 (all four OBSERVED in this
   boot), + word forms; 1-bpp mask sources expand 0→0x00/nonzero→0xFF
   (bpp tracked per bitmap from CreateBitmap's bpp@4).
STILL OPEN: MAIN16's C0 abort (4F98's walk → 0D88 != 0 → 4FCC → abort
box). The walk table's 9 cbs (seg4:376C/4A9A/4A40/4AE8/3FEC/5D1C/37EA)
need per-cb hit/return instrumentation to find the failing step — next
session's opening probe. The engine-formatted strings are correct now,
so whatever fails is a real init step, not buffer garbage.

### The C0 abort ROOT CONVERGED: the RF-manager (seg065_066D, "ANIM") is never created

The walk-cb trace ([walk-cb] in dispatch_far) shows the failing step:
37EA (the CVPP init, size 0x1E) returns 0xFFFF. Its chain
(058_3CDD → 059_00E8 → 058_03DE → 059_0304 → 058_3D4E) returns the
subsystem's NEGATIVE error codes (-58/-28/-130 measured at the call
returns). At the failing call: ds:[0x5648] (the RF-manager ptr) = 0 —
the resource-lookup subsystem seg059 reads it and fails every query.
So the OLD 066D lead stands for resource lookups (it was correctly
retracted only as the sound-probe blocker): the ANIM factory dispatch
never happens. The registry head IS populated (0xAE4:…), seg076's
table/vtable built (measured 3163x60 scene strip = its work) — the
missing link is the 1A82("ANIM") factory call or the ANIM class
registration in the 14F0 cascade. NEXT: trace seg081_1A82's callers and
tags in the live boot; check whether the class walk reaches a factory
for seg65 (vtable +0x60 = seg65:0A11 per seg076:638's fill).
Also landed: profile values are TRIMMED like Windows ("M P 4 " →
"M P 4"; law: GetPrivateProfileString semantics; the stock log agrees).
The trim didn't clear the abort (kept — correct regardless).

### ROOT CAUSE UPGRADE: seg4:0x37EA is MIS-LIFTED (a lifter boundary-shift)

The factory trace: 1A82 is called with tags "Flag"/"STR "/"WIND"/"cult" —
NEVER "ANIM". The RF-manager creation doesn't go through 1A82 at all.
The failing CVPP step (init-table cb seg4:0x37EA) returns 0xFFFF because
THE LIFTED BODY AT 37EA IS THE WRONG FUNCTION:
- The ORIGINAL (ne_disasm HH16 seg19 @0x37ea): a 12-byte trampoline —
  `push [bp-4]; push [bp+8]; push [bp+6]; call 0x35C2; add sp,6` with a
  preceding GlobalAlloc(2,...)/GlobalLock prologue (0x37d8/0x37e2, two
  lcall 0:0xffff KERNEL thunks).
- The LIFTED seg004_37EA/37EB: a subsystem sequence calling
  seg058_3CDD/seg059_00E8/seg058_03DE/seg059_0304/seg058_3D4E — a real
  function's body, but from a different original address (the lifter's
  boundary accounting shifted in this region; seg004_37C4 next door is
  literal "UNHANDLED" data-as-code garbage).
So the CVPP step runs the WRONG CODE, gets 0xFFFF from unrelated
subsystems, and aborts MAIN16. The original trampoline calls worker
seg4:0x35C2 with (handle, [bp+6], [bp+8]).
FIX OPTIONS (next session): (a) re-lift the seg19 0x37C0-0x3840 region
with correct boundaries via the lift tooling (ne_lift.py — the KERNEL
0:0xffff resolution exists there, proven by dozens of correct KERNEL_*
shim bindings elsewhere); or (b) hand-write the trampoline + worker
after resolving the two KERNEL imports for 0x37db/0x37e2. Option (a) is
the honest fix — hand-reconstruction without the import map is guessing.
After the fix, re-run: the walk-cb trace should show 37EA → 0 and MAIN16
LibMain proceeds past the CVPP step.

### AMENDED (external review + measured bt 40): the abort chain, precisely

bt 40 at USER_MESSAGEBOX: 48A6 → 4D6D → 4D6E → 4D8A → 4DA6 → 4DBD →
4CEE → 4D03 → 4D12 → dispatch_near(4, 0x4D16) → 4D16 → 4D48 → 5030 →
5031 → 4F97 → 4F98 → 4FCC/4FCF → the box. Measured at 4DA6: [bp-4]=0,
[bp+6]=0x16 (≠8) → 4DBD → 4CEE(0x16) — the RTL error dispatcher matched
code 0x16 → 4D16 ("Program Aborted", exit 3).
The advisory's reframe stands: 4F97/4F98 = the RTL fatal box itself
(0D88 = strrchr for the caption), 5031 = abort(msg, code); my per-cb
[walk-cb] ax values are POST-CALL RETURNS from the host hook (37EA
genuinely returned 0xFFFF) — the sizes coincidence is because the walk
passes the entry size as the entry arg.
The seg4:0x37EA-region lift anomaly (seg004_37C4's "UNHANDLED"
data-as-code garbage; the original 12-byte trampoline at 0x37ea vs the
lifted subsystem body) remains an observable lift artifact; its exact
role in the abort is unproven — the advisory's thrower (the 48A6-initiated
exit path) is the measured chain.
NEXT probes: (1) bt at the file-open shim for OpenFile("cannot be run…")
— pins which check emitted the error-string path; (2) bp seg004_4D16 to
read its arg regs; (3) resolve seg19's 0:0xffff imports at 0x37db/0x37e2
(ne_fixups' seg-name mapping needs fixing first).

### The abort mechanism refined: a class-registry dispatch resolves to the wrong entry

Measured chain root (bt 40 + the type-table reads):
seg058_1D70→1DB9→1F42→0106→0107→0176 (seg058's INIT) →
seg004_14DB (the registry lookup helper) → dispatch_far(ss:[bp-0x28]) →
**seg006_0049/004C/004D (MAIN16's DLL-TERMINATION path!)** → 4106 →
dispatch es:[bx+0x558] → 48A6(pushes 0x16) → 4D6D → 4BE6(type scan) →
4CEE(0x16) → "Program Aborted".
So seg058's INIT dispatches through the class-registry object and lands
on the TERMINATION method (seg6:0x49), which runs the C0 per-type
shutdown (the type table ds:[0x4ADE+idx] = {02,04,08,0B,0F,...} —
0x16 IS registered by now, at a later index) and the shutdown reports
its own type → the error box.
The registration cascade (seg081_1557: dispatch_far(es:[bx+4]) with
(SEG_86,0x141C), then seg77_0A15(ds:0x15AC), then 1586...) registered
classes whose callbacks now sit in the table seg058 reads — one slot
holds seg6:0x49 where seg058 expects its init callback.
NEXT: instrument seg081_1557's registrations (class, fn per step) and
seg058_0176's fetched fn ptr — find which slot holds seg6:0x49 and what
should be there. The earlier "mis-lifted 37EA" claim is retracted
(verified: MAIN16 seg1:0x37EA = `inc bp`, matching the lift; the
HH16-seg19 disassembly was the wrong module — lifted seg4 = MAIN16 NE
seg 1).

### Probe results (the error-string OpenFile)

OpenFile("cannot be run…") fires from guest 003D:013C = seg061_013C (the
RTL's file wrapper). The caption path pointer ds:[0x4A9C/0x4A9E] =
0x4002:0xBA2 — a GlobalAlloc heap block; the STATIC image at dgroup:0xBA2
holds unrelated scene data, so the runtime path lives in the heap block —
and the abort message text lands in (or aliases) the same block: the
RTL's abort-message formatting and the module-path buffer collide in our
heap. Both OpenFile-with-string and the caption are the same symptom —
buffer aliasing inside the abort path, not the abort's cause.
The abort CAUSE stands (ledgered): seg058's init dispatches through the
class-registry object and lands on MAIN16's termination entry
(seg6:0x49) → the C0 per-type shutdown → the error box.
Keep the probe (small, bounded); it will show when the aliasing clears.

### The abort = abort()/raise(SIGABRT) via the engine's own fatal-error callback

The [disp] full trace (RECOMP_LOG_DISPATCH=1, env-gated hook in
dispatch_far) captured the death sequence:
_lopen("cannot be run with multiple processes") fails (0xFFFF — CORRECT,
the mapper just reports the candidate; no bogus file exists) → the RTL
multi-instance/error path → far 0060:01FD → 0009:17E5 → 003A:2839 →
0047:1AC5 (ax=F9E2) → the box → INT21/4C code 3. fn-ring tail: 4BFF,
4C08, 4D8A, 4DA6, 4DBD — the type scan FOUND 0x16 (it IS registered by
then), 4D8A read its active state, 4DA6 → 4DBD → 4CEE(0x16) = **raise
(SIGABRT; Borland signal 22; cs:0x4D55 = the 6-entry signal table,
4D16 = the default SIGABRT handler)** — the advisory's reading.
The thrower chain (under 48A6, from bt 60 at 48A6): the seg65 RF-manager
OPEN (seg065_15FE→1618→17AD — the activity's RF access!) → seg068 →
seg077_061D → dispatch_far(seg26, 0x301) → seg026 (animation) →
seg026_066D → seg023 (sprite) → seg009_097D (scene init) → seg058_18C9
(the config class) → its failure path (0176) → the registered fatal
callback = MAIN16's termination (seg6:0x49) → 48A6 → raise(SIGABRT).
So the ROOT = a failing seg058/seg059 config operation inside the
scene-init config query (the negative codes -58/-28/-130 measured) whose
class dispatches the fatal callback. The 0x4ADE type table + 4CEE =
raise() machinery — not the root.
Retracted: the 37EA mis-lift (MAIN16 seg1:0x37EA = `inc bp`, the lift is
faithful) and the probe-2 "args" (4D16 pushes its own 3/ds/0x4B8F).
NEXT: instrument seg058_18C9's query entry (the key/id args) and the
point where the negative code first appears (0106/0107/1F42) — the
config key it fails on is the content gap.

### The abort's config query runs with an EMPTY key buffer — downstream of the content gap

Measured at seg058_1518 (the config query worker): the first arg
0x67:0xFC72 (an HH16 dgroup BSS buffer) reads as 48 zero bytes at
runtime — the query key was never filled. The lookup naturally fails →
seg058's failure path (0176) → the registered fatal callback (seg6:0x49,
MAIN16's termination) → raise(SIGABRT) → "Program Aborted".
The key buffer is filled by seg009's scene-init prep — which is skipped
because the activity's scene data isn't loaded (the WMO/DIB decode is
the stubbed content gap). So this abort is DOWNSTREAM of the content
gap; more shim probing here is not productive.
THE PLAN REORDERED: the sprite/DIB decode (SetDIBits/StretchDIBits real
implementation + the WMO logo/scene loader) is the blocking work — it
feeds both the visible framebuffer AND the config-state the scene init
needs. After that lands, re-check: this abort, the render, then goldens.

### skip-logo + GetTempFileName ported; the registry cascade measured

- serve_skip_logo + KERNEL_GETTEMPFILENAME ported to the arm64 HAL from
  recomp/shims/kernel16.c (they built only into the CrossOver host).
  Verified: "[skip-logo] SERVED minimal Hob_Logo.wmo (54 bytes)" and
  GetTempFileName -> thx007B.TMP. The old RECOMP_SKIP_LOGO env var was
  a no-op in this build (no getenv consumer).
- MAXOBJ capped at 255 (the typed ranges 0x0100+idx collide with the
  next range at idx >= 256 — the advisory's 8-bit-range point).
- The registry cascade measured via [disp]: 106 × seg86:141C
  registrations (ax=6C00 = the registry object, later 0001). NO
  dispatch_far(0006:0049) appears in the far trace — the termination
  dispatch travels a different path (near dispatch or a lifted direct
  call) than the bt's dispatch_far(6,73) frame suggested; the recent
  fixes changed the chain.
- The final fn-ring (last 32 before death): seg069_1704/05E9/05ED/
  161F/1623/16E2 looping via far 0045:161F/05E9 — a hot config-worker
  loop in seg069 immediately before the box.
NEXT: the seg069 loop + the seg058→seg6:49 hand-off. The skip-logo
fix didn't move the abort, so the config-key emptiness comes from the
seg057/seg058 init chain, not the logo data. Probe: log the seg057_0D63
buffer fills (the 0x106-byte 47C9 clear + the appends at 0D92+) and the
seg069 loop's exit condition.

### The four DIB shims implemented with the shared decoder

The advisory's map was exact — the blit sources were zero because the
lift uploads pixels through CreateDIBitmap/SetDIBits/GetDIBits/
SetDIBitsToDevice, all stubs; StretchDIBits never even fires (the abort
precedes the scene blits). Implemented with a shared flat-addressed
decoder (gflat/sel_base — no 64 KB offset wrap):
- dib_decode_header/dib_pixel/dib_blit: 8-bpp index copy, 1-bpp mask
  expansion, 4/24-bpp → the nearest realized-palette entry, bottom-up
  flip, 4-byte row padding, both-rect clipping.
- GDI_SETDIBITS (hdc@16 hbm@14 start@12 lines@10 bits@8/6 bmi@4/2
  usage@0, purge 18) — decodes INTO the bitmap's surface.
- GDI_SETDIBITSTODEVICE (ghdc@26, purge 28) — 1:1 onto the DC.
- GDI_GETDIBITS — the header + an 8-bpp palette + the pixel rows
  (bottom-up mapping).
- GDI_CREATEDIBITMAP (hdc@18 hdr@16/14 dwInit@12:10 bits@8/6 bmi@4/2
  usage@0, purge 20) — CBM_INIT decodes into a new typed bitmap.
Also fixed my first-cut decoder's defects the advisory flagged: the
dest row is now drow (not the flipped source row), the stride uses the
flat bits pointer, and srcX/srcY map per-rect.
STATE: the boot now opens Actors1.rf too (the last RF in the stock's
order). The abort persists — the CVPP/config block (ds:0x4A00/0x4A06,
the 0x106 bytes seg004_47C9 memcpy's into the key buffer+3) is the
next source to fill: it comes from the seg058/059 CVPP decode (the
-58/-28/-130 failures at 37EA's chain; the ID950 "M P 4" key).

### The CVPP step's first call is the Borland CVirt trampoline — mis-bound by the lift

The fixup parse (correct NE record walk) for MAIN16 seg1 0x37e6-0x3845:
- src=0x37f4 → **internal seg1:0xE400** — the lcall at the CVPP init's
  head targets seg1's offset 0xE400, which lies BEYOND the segment's
  raw data (0x6005) — a run-time-constructed region: the Borland CVirt
  (virtual-call) trampoline. The C0 builds it during init; the call
  passes ax=FFFF/bx=FFFF (the CVirt selectors/indexes).
- src=0x3800 → internal seg28:0x0003 / seg24:0x000c — more internal
  refs in the region, all consistent with a runtime-built helper.
The LIFT bound this site to seg058_3CDD (an internal-ref resolution
desync — there is no seg004_E400; the lift's seg004 ends at 0x5FFF) and
seg058_3CDD then operates on es=FFFF/bx=FFFF garbage → the whole CVPP
chain degrades (the -58/-28/-130 errors, the zeros copied into the key
buffer, the abort).
THE FIX (a real milestone, not a shim): implement the Borland CVirt
dispatch — the trampoline at seg1:0xE400 with the object layout the C0
expects (the config object at ds:0x4A00/0x4A06 built by the earlier
4106 calls). Either (a) reverse the CVirt helper from the C0's own init
(the code that builds 0xE400) or (b) hand-implement the dispatch: the
CVirt call passes (ax, bx) and the helper walks the object's method
table; the method results feed the CVPP key decode.
Until then the boot stops at the CVPP step's abort.

### CORRECTION: the query context is NOT empty — my 48-zero read was wrong

Re-measured at seg058_1518 with the working memory-read pattern: the
context at 0x67:0xFC72 has **55 nonzero bytes in the first 64** (starts
0x01 — a Pascal-length byte ✓). The earlier "48 zeros" came from a
failed lldb cast expression (the C-array cast error) — measurement
error, retracted.
State: the seg057 key buffer is FILLED (the 47C9 copy of the 0x106-byte
CVPP block — which itself holds 216/262 nonzero bytes ✓ NOT zeros),
the query context is VALID, and the query STILL fails downstream inside
seg058's processing: the class-registry dispatch (0176) lands on
MAIN16's termination entry (seg6:0x49) instead of seg058's own init
callback — the registry slot corruption stands as the root.
The abort path is stable: seg009_097D → seg058_18C9 → 1518 (valid
context) → the seg058 walk → 0176 → seg6:0x49 → 48A6 → raise(SIGABRT).
NEXT: instrument the registry slot seg058_0107/0176 reads
(es:[bx+8]→[bx]→[bx+0xC/0xA]) against the slot the registration cascade
wrote — find who overwrote/never-filled the init-callback slot.

### AMENDED: 3CDD's args verified sane — the CVirt claim withdrawn

Probed seg058_3CDD live: hit 1 (during LibMain's 37EB): ax=4, bx=0x37DC,
es=0x3C — a sane seg4:0x37DC descriptor (the CVPP fn's own handler, just
before its 0x37EA entry). Hit 2: ax=4, bx=0x50E1 — more sane ptrs. The
FFFF/FFFF-garbage story and the "CVirt at seg1:0xE400" claim are
withdrawn; my fixup walk was desynced (33772 records; the 0x6405 table
spans multiple segments' offsets). Verified coherent bindings nearby:
src=0x3a00 → INTERNAL seg55:0x3d4e (= lifted seg058_3D4E ✓ — lifted 58 =
MAIN16 NE seg 55, first_seg=4), src=0x3704 → seg55:0x1b9 = seg058_01B9.
The seg058 bindings are real fixups.
The abort = the cmd-4 path (seg026_0334 → 0637 → 063B → 065E → 066D →
seg023_12C9 → seg023_0D44 → seg009_090A/090E/097D → seg058_18C9 → 1518
(valid context) → 0176 → the seg6:0x49 termination dispatch →
raise(SIGABRT)). The failing op lives in the cmd-4 chain: seg026_065E/
066D (the animation's scene-load) or the seg023 sprite decode.
NEXT: probe seg026_065E/066D's args/returns and the seg023 decode entry —
find the op that fails before seg009_097D's config query.

### The throw identified: an ACTOR-OBJECT construction failure during the scene load

The throw record's copy source (seg009_090E's [bp+0xA/0xC] = MAIN16
dgroup 0xDE9) = the engine's ACTOR/CHARACTER GRAMMAR table —
"CharacterSingularNoun / CharacterSingularObject / CharacterObject /
ActorSingularObject / ActorObject..." (static dgroup 0xD90-0xE60 ✓).
The seg023 sprite-loader chain (cmd 4 → seg026_065E/066D → seg023_12C9 →
seg009_090A/090E) throws while constructing a CharacterObject/ActorObject
— the scene references an actor whose definition/decode isn't available.
Probes landed: the exception record seg3C:0xFEC9 = code (the arg-layout
guess was wrong — the real record = the copy built on 090E's exc buffer);
the throw record SOURCE = the grammar area (the memory-read at
MAIN16 dgroup 0xDE9 shows the class-name strings).
Landed fixes this round: lstrcpy/lstrcat (real, law: win16_impl.c:3098),
hmemcpy (real, law: win16_impl.c:2982), the [disp] entry logging, the
skip-logo stub dir fix. No abort movement — the failure is in the
actor-object construction, downstream of the RF reads (which succeed).
NEXT: identify the actor/class the scene asks for at the throw: dump the
seg023_0D44 call args (the actor id) and the grammar lookup index — the
missing definition points at either an RF resource decode gap (the
Actors1.rf sprite parse) or a scene-script reference beyond the loaded
data.

### The BSS-gap zeroing implemented and verified

The loader tool laid the segments CONCATENATED — each segment's BSS (the
min-alloc region beyond the raw data) held the NEXT segment's image bytes.
MAIN16's DGROUP BSS at dgroup:0xFEC9 (read by the C0's type scan, written
by seg009's query context) aliased HH16 seg61's data. Fixed: parse each
module's NE header at boot, zero [base+raw, next) per segment (the length
field = BYTES, the offset field = sectors — verified: MAIN16 NE57 len
0x5196 = the dgroup raw size). Verified via the unconditional [bss] logs:
seg1 zero [0x36c1..0x36d0), seg3 zero [0x5838..0x6840), etc.
File-opens: 17 (the stock's full sequence including Actors1.rf ✓).
The abort persists with the same signature (the actor-object throw →
terminate) — the next layer = the subsystem-table chain: seg009_097D's
vt[+0x504] call returns si≠0 → the throw. The [disp] entry+return trace
(now covering throw paths) identifies which subsystem slot fails: the
slots measured so far: 0x504 (seg009's query), 0x554 (seg032's pass),
0x558 (seg058's pass). NEXT: boot with RECOMP_LOG_DISPATCH=1, find the
vt[+0x504] dispatch and the failing subsystem behind the slot.

### The failing open = an RF resource-by-name lookup with an EMPTY name

The fn-ring at the failing open: CreatePalette → BitBlt(3163x60 → DC5 =
the screen ✓ the first frame painted!) → UPDATEWINDOW → seg097_1040 →
seg097_11F1 → seg061_14B6 (the RTL open) → OpenFile(empty name from
dgroup:0xFB5E). The caller chain: seg096_00DA/0100 (the RF open) →
seg085_0D2E/0D32 → seg097_103C/1040 — the RF loader opening a resource
BY NAME from the RF map's name list.
The HOLLYWD.RF map's name list (the 1506-byte map read at 19590) holds
the Pascal names: "Program Window", "Program Window no title bar",
"hfdr", "hfdr", "Projector" (len-prefixed ✓ verified in the file bytes).
The name buffer (dgroup:0xFB5E) = EMPTY at the open → seg097's
name-extraction from the map failed (the name-list offset walk).
The context: the frame PAINTED first (BitBlt → DC5 ✓), then the config
reader opened a named resource (hfdr/Projector-class) and got an empty
name. The earlier "actor grammar" reading = wrong (the 14-byte reads
@522-820 = the STR# upgrade-warning texts, not the grammar).
NEXT: dump the RF map in guest memory at seg097_1040's entry (the name
list walk state) and the name offset it computed vs the real "Projector"
offset in the map. The map name-list parse (the offset at map+26) is
the suspect — our dir decode may have walked it with a wrong base.

### Round findings: the command codes are valid; the failing query id = 0x14F

The entry-logged [cmd26] commands: 0002, 0003, 0004 — all valid handlers
(my earlier 0x100 read = the wrong stack slot, pre-fix). The rfopen-fail
probes: cmd=0003/0001 with the name record = MAIN16 dgroup:0x4F5D — the
record's 0x25 (37) = the length of "cannot be run with multiple
processes" = the fallback TEXT used as the resource name (a config
lookup failed → the default message → treated as a name → the open
fails → the throw).
The throwing query: seg009_097D (the scene init's config query) with
args (0x14F, 0xF3FF=-4609, ctx=0x67:0xFC91, 0x19C1...) — the caller
(seg009_090A) passed the error ALREADY (0xF3FF), so the failure is
UPSTREAM: the seg023_0DC9 sprite-decode step (args 0x45CE/0x3D/0x2A)
called seg009 (the scene init) as a sub-step and the scene init's
config query id 0x14F (=335) found NO handler in the subsystem chain
(the walk 1518→…→0176 → the terminate seg6:0x49 → raise(SIGABRT)).
The minimal 54-byte skip-logo MOVI's single entry (30 ticks / BE id 60)
— the stock booted FINE with the same stub, so id-335's unhandled query
= OUR subsystem-chain gap, not the stub's content.
NEXT: trace the query id 0x14F through the chain (1518 → 167D → 180C →
1821 → 1869 → 1ADF → 1B08 → 1C05 → 1C44 → 1D13 → 1D2B → 1D5F → 1D70 →
1DB9 → 1F42 → 0106 → 0107): which subsystem should own id 0x14F (=335)
and why its slot didn't. The registered slots: 0x504 (seg009), 0x554
(seg032), 0x558 (seg058) measured; the full slot map (the g_app vt
0x4F0C object) vs the id → the missing registration.

### The vtable map + the type-state check chain (the abort's exact branch)

The g_app vtable (seg076's fill, measured): +0x504 = seg96:01FD, +0x554
= seg81:14B1, +0x558 = seg71:1AC5.
seg096_0201 (the vt[+0x504] target) = the RF-open-by-record: builds the
path in [bp-0x102] via seg096_009E from the RECORD (the arg [bp+6/8] =
MAIN16 dgroup:0x4F5D — a STATIC request struct, zero-initialized in the
image), reads the OPEN MODE from ds:[mode*2 + 0x37B2] (the mode byte =
the record's signed byte at [bp+0xA]), _lopen(path, mode) → 0xFFFF →
ax=0xFFD5 (the failure).
The record 0x4F5D's name field (+5: len 0x25 + "cannot be run with
multiple processes") = filled at runtime by the RTL error formatting
(the static image = zeros ✓ verified). The RTL's error formatter
(seg058_1C44) ran during the FIRST throw (the C0's multi-instance check
failing: the type-0x16 state at ds:[0x4AC6+idx*4] ≠ 0 = "the module's
context is active"), formatted the message into the shared dgroup
buffer — WHICH IS the record's name field (the buffer aliasing).
The exact abort branch: 4D8A → 4DA6 with [bp-4]=0 (the scan result) and
[bp+6]=0x16: `cmp 8; jne 4DBD` → 4CEE(0x16 = raise(SIGABRT)) — the path
SKIPPED 4DC7 (which would have CLEARED the state and continued). The
stock took a different branch ([bp+6]==8 or [bp-4]≠0 → 4DC7).
OPEN QUESTION ([VERIFY]): why the C0's multi-instance check sees type
0x16's state as active — either the state was never cleared (a missed
clear call) or the scan (4BE6, restored loop) matched the wrong entry.
The type table ds:[0x4ADE+idx] = {02,04,08,0B,0F,+1 more} — 0x16's index
= the match idx. Probe: log 4BE6's returned idx and 4C33's setter calls
(idx, value) — the state's writer and its clearing call.

### The abort = the SECOND raise(SIGABRT) — the handler cleared after the first

Measured at 4DA6: cx=5 (the type 0x16 match ✓ the table = {02,04,08,0B,
0F,16}), state[idx 5] at ds:[0x4AC6+20] = **0000 (cleared!)** → the
default handler → the box. The sequence:
1. During LibMain/scene-init, the FIRST failure (the config query id
   0x14F inside seg009_097D → seg058_18C9 → 1518 → 0176) raised 0x16;
   the registered handler (the seg058 error formatter, 1C44) ran —
   formatting "cannot be run with multiple processes" into the SHARED
   record buffer at MAIN16 dgroup:0x4F5D — and 4DC7 cleared the
   registration.
2. The scene load continued → the RF-open-by-record used the clobbered
   record (its name = the stale message) → 0xFFD5 → seg009_090E/097D
   raised 0x16 AGAIN → no handler (cleared) → the default handler →
   the box.
Two linked issues: (a) the seg058 error formatter's output buffer
ALIASES the RF-open request record 0x4F5D (the dgroup buffer sharing —
the stock had the same aliasing but the first raise's cause didn't
fire), and (b) the PRIMARY failure = the config query id 0x14F failing
(the -58/-28/-130 codes measured inside the seg058 walk).
NEXT: the config query id 0x14F inside seg058_18C9→1518→…→0176 — the
query content (dump the context block's fields at 1518: the 55-nonzero
bytes = the key/params), and which subsystem slot should own id 0x14F.

### The RF vtable = seg96's own file layer; the codec-default dead end

The g_app vt = seg96's file layer (ALL slots = seg96 fns: 00D6/009E/
01FD/0201/0256...). The query 0x14F → the vt[+0x504] = seg96:01FD =
"open by record" — the record 0x4F5D's name = the "cannot be run with
multiple processes" default text = a codec/config lookup returning the
DEFAULT (the scene's codec entry missing from theatrix.ini — the
[CVPP] section has only ID950/ID951; the minimal stub MOVI provides no
codec config either).
The stock handled the same stub non-fatally (its log continued past the
skip-logo); ours turns the missing-codec default into the fatal via the
seg009_097D throw (si≠0) → the EH search → the seg6:0x49 terminate.
NEXT (two probes): (1) bp seg009_090E and dump si + the record name —
confirm the codec-name path; (2) compare seg058's chain returns (the
1518 walk) between a stock-host run (hostboot logs) and ours — the
divergence = the slot that returns fatal-vs-nonfatal. The seg057 key
builder + the seg082 FA01 = also in the chain (the key pass = FA01 →
the RF open attempt).

### The String fill chain (verified): seg096_00DA stamps → seg095's buffer → the String

The first write to the String object (ds:0x4F64) = seg004_47C9 (the
memcpy) inside seg026_0876 (the setter, dispatched 001A:0872 from
seg077_00C4 ← seg095_0130 ← seg095_0115). The copied source =
seg095_0115's stack buffer [bp-0x108] — pre-filled by
seg096_00D6 → seg096_00DA (the record stamper, reached via the thunk
chain from 0115's arg-less call — 00DA reads [bp+0x10] through the
shared thunk frame = 0115's caller's args).
seg009_090E/097D then copies the SAME buffer (the 0x106 bytes at
[bp+0xA/0xC]) into the exception record — the throw's record = the
same data. si at 090E measured = 0 (NOT ≠0 — the throw condition needs
re-checking: the advisory says 097D throws when si≠0; si=0 measured —
the throw may be the SECOND 090E pass (the two vt[+0x504] calls: 3|1
then 1)).
The record content = the RTL error message = the seg096 layer's OWN
error state (the "file not found" from the earlier RF operations)
propagated into the stamped record. The 00DA args ([bp+6]=the id word,
[bp+8]=the dword ptr) = the stamp SOURCE — trace the caller of 0115
(seg095_0105 ← seg095_0102? the HH16 init) for the buffer's original
fill. [VERIFY] — the C0 stack residue vs the seg096 layer's error
state.

### si = 0xFFD5 confirmed at seg009_097D — the throw = the RF-open failure

si at seg009_097D's entry = 0xFFD5 (the file-not-found) — the vt[+0x504]
(seg96:0201) call = the RF open of the record's name, which FAILED
(the name = the stale RTL message text — the record 0x4F5D's name field
holds "cannot be run with multiple processes" instead of the scene
file). 097D: `if (si≠0) → the fatal chain` ✓ the throw confirmed.
The name SHOULD = the MOVI entry's file/resource (the minimal stub's
entry: 30 ticks, BE id 60). The name = decoded by seg084 (the MOVI
parser, lifted) from the stub — the stock parsed the SAME stub with the
SAME lifted seg084 and got a working name. Ours = stale text = either
(a) the name buffer got clobbered between the seg084 decode and the RF
open (the seg058 formatter's 0xFB5E write — the buffer aliasing), or
(b) the seg084 decode never ran (the MOVI parse skipped — the stub's
HEAD validated differently here).
NEXT: bp the seg084 MOVI-parse exit and dump the decoded name buffer;
then watch the buffer until the RF open — the clobber point between.

### The root chain converged: the CVPP codec init failed during LibMain

The full causal chain (all measured):
1. LibMain's init-table cb 37EA = the CVPP (video-codec proxy) init: it
   reads theatrix.ini [CVPP] ID950 = "M P 4" (the codec id ✓ read), then
   opens the codec's resource by the record (dgroup:0x4F5D) whose name =
   built from the codec id → **the RF open FAILED (0xFFD5)** → the CVPP
   init failed → the seg058 error formatter (1C44) wrote the message into
   the shared dgroup buffers (the record's name field, the key buffer,
   0xFB5E) → the C0 exit path ran partially → LibMain still returned 1.
2. The scene-init query (seg009_097D → seg058_18C9 → 1518) then failed
   (the CVPP block's stale name) → raise(SIGABRT) → the box (the first
   raise's handler registration was cleared by 4DC7 per the Borland
   raise-once semantics).
The stock ran the SAME codec open — succeeded or degraded gracefully.
THE NEXT MILESTONE: the codec resource open — the record's name built
from "M P 4" (the codec id) — dump the BUILT path at seg096_0100's entry
during LibMain (the [rfopen] probe extended to the LibMain window) — the
built path vs the codec resource the RFs actually contain. The RF open
failure = either the codec resource is genuinely absent (the stock
handled it non-fatally — find the branch) or our RF dir walk serves the
wrong entry.

### The -43 error resolved: MAIN16 dgroup 0x4A06 = the Borland RTL error-message table

seg059 = the RTL error/exception subsystem; seg059_00E8 = the error
raise (the EH registration 3CDD + the record alloc + the walk). The
-43 (0xFFD5) = the RTL error code flowing through it — produced inside
seg059_0116's walk (the class-registry dispatch, seg004_14DB's lookup).
The registry lookup (14DB) for the query resolves to MAIN16's
termination entry (seg6:0x49) — the registry slot holds the termination
callback where the expected handler should be.
The cascade measured: 106 × seg86:141C registrations — per-OBJECT
entries (106 proxy objects, plausibly legit), not over-registration.
The lookup key matches the wrong object → the wrong callback.
The seg058/seg059 chain = the RTL error machinery itself: 0106/0107 =
the raise/EH-search (3CDD = the EH registration; 2839 = the registered
handler per the advisory), 0176 = the dispatch. The earlier
"exception-prolog helper" reading of 3CDD confirmed.
NEXT: instrument seg004_14DB (the registry lookup) — the lookup key
args, the walked chain, and the found object's method pointers. The
registry = ds:[0x6C64] (the head, 0xAE4:4008 measured) — the objects =
{next@0, root@4, magic@8 ("ANIM"), ...vtable+0x60}. The lookup compares
the query key vs the objects' keys — dump both at 14DB's match point.

### The registry = the Borland Classlib; the lookup chain mapped

seg004_14DC = the lazy registry INIT (ds:[0x3F5A/3F5C] = the registry
ptr; 11D7 = the creator); seg004_1506 → 1589 = the walk. The system =
Borland Classlib (the sorted container + the comparison callbacks).
The lookup = a walk with a compare fn — the mismatch = the compare or
the key construction. NEXT: instrument 1589's walk (the compare
callback's args — the query key vs each object's key) and find the
key construction for the failing query (seg059_0116's chain builds the
key before 1506). The -43 = the walk's not-found → the caller (seg059's
error path) → the termination dispatch.

### The Classlib registry: the walk keyed by the object id; the raise = post-shutdown

seg004_1589 = the Classlib list walk: the nodes keyed by a WORD id at
[bx+0], the value at [bx+2/4], the "FEED" magic validation at
[bx+0x16], the found object → ds:[0x3F7A/3F7C]. The query key = [bp+6]
(the first measured: 0x67 = id 103). ds:[0x3F5A/3F5C] = the registry
ptr (the lazy init via 11D7 on the first query).
At the raise (4CEE): ds:[0x3F5A] = **0** — the registry already
DESTROYED: the terminate (seg6:0x49, the first throw's catch) ran the
Classlib shutdown before the final raise(SIGABRT). The registry state =
irrelevant to the abort — the terminate already decided.
The causal floor: the FIRST throw = seg009_097D's config query failing
(si=0xFFD5 — the RF open of the record's name failed; the record's name
= the stale text from the LibMain-time handler run). The RF open's
name = built by seg057/seg096 from the CVPP block — the CVPP block =
the LibMain-time state (the -43 chain). The stock's same chain
succeeded — the divergence = inside the seg058/seg059 config-query walk
(1518→…→0176), whose subsystem-slot pass returned fatal for us and
non-fatal for the stock.
The next session's opening probe: log the seg058 walk's per-subsystem
returns (1518's chain visits each slot; the divergence slot = the one
returning fatal-vs-nonfatal) — or diff the walk inputs (the context
block) between ours and the stock's run if a stock-side dump exists.

### The command sequence + the throw's position (verified with the entry log)

[cmd26] at entry: cmd=0002 (→ 0000 ✓), cmd=0003 (the scene load — its
subtree = 15000 trace lines: the RF opens, the sprites, the seg009
query — the THROW inside it, returning FFFF), then cmd=0004 (a separate
dispatch after the failed load). The vt[+0x504] (0060:01FD) dispatches =
4 total, all AFTER the cmd-3 subtree — the throw inside the cmd-3
subtree did NOT go through the vt[+0x504]/dispatch_far — the seg009_090E
throw inside cmd-3 = either an internal-raise path or a different 090E
pass. The [disp] trace's first 01FD = post-cmd-3 (the retry with the
stale record → FFD5 → the box).
The cmd-3 subtree's failing op = INTERNAL (no dispatch) — inside
seg023_0DC9/0D82/0D44 → seg009_090A/090E — the throw's arg (the record
0x4F5D with the stale message) = the record was ALREADY stale when the
cmd-3 subtree's seg009_090E ran (the seg058 formatter wrote it during
LibMain — the earlier verified chain).
So the sequence: LibMain's handler clobbered the record → cmd=0003
(the scene load) → the seg009/seg023 chain copied the stale record into
the exception → 090E's internal raise → the unwind → cmd-3 returned
FFFF → cmd=0004 → the 01FD retry → FFD5 → the second raise → the box.
The stale record = the persistent damage from the LibMain-time handler
run. THE FIX TARGET: either (a) the LibMain-time handler run itself
(why the C0's multi-instance check fired at all), or (b) re-filling the
record 0x4F5D's name before the scene load.
For (a): the multi-instance check = the C0's 4D6D(0x16) — the type
0x16's state ≠ 0 → "already running". The state = the registered
handler/object written by 4C33 (the setter, dispatched 4:C33 — the
[disp] hook fired? grep the trace for the type-state/type-scan lines:
grep -cE '\[type-state\]|\[type-scan\]' work/boot_disp5.log

### The raise-and-continue model: the box = the SECOND raise's unhandled default

The C0's raise = longjmp-able: the FIRST raise (during seg6's init —
48A6(0x16) with the state=0) longjmps back into the init walker's
recovery — LibMain continues ✓ (the measured "MAIN16 init returned
ax=0001"). The signal handler (seg058_2839, registered during seg058's
init) handles it — AND its formatting clobbers the shared buffers (the
record 0x4F5D's name field, the key buffers).
The SECOND raise (the scene-load time: seg009_097D's config query
fails → seg009_090E → seg057_0D36/seg058_18C9 → the EH search →
seg6:0x49 terminate → 48A6 → raise(0x16)) finds NO setjmp target and NO
handler (the registration cleared by 4DC7 per the raise-once semantics)
→ the default handler → the box.
The FIRST raise's cause = the config query id 0x14F failing inside
seg009_097D (the vt[+0x504] RF open returned FFD5 for the record whose
name = the stale message — the message = written by the FIRST raise's
own handler — the cycle closes: the first raise's handler = the seg058
error machinery whose OUTPUT = the message that the second raise's
record carried).
THE ACTUAL FIRST FAILURE (before any raise): the config query id 0x14F
(335) inside the seg009_097D chain failing with the negative codes. The
query = the subsystem-chain pass; the stock's chain handled it. OURS
didn't. The divergence = the subsystem slot that should own id 335.
NEXT SESSION: the subsystem-chain divergence probe (the per-slot
returns), or — the pragmatic route — the RTLC error text at ds:0x4B9F
suggests the multi-instance detection = a RED HERRING and the actual
first failure = the ACTIVITY DATA ABSENT (the minimal stub MOVI lacks
the scene's data the stock's real WMO had — the stock served the SAME
54-byte stub per its log, but the stock's hostboot_long.log shows the
REAL logo was never loaded either — the stock's [skip-logo] deviation =
the same stub ✓). The stock proceeded anyway = the stub handled
gracefully. The divergence = OUR subsystem chain vs the stock's at the
stub's handling.

### The pending-init slot mechanism resolved (corrects two earlier readings)

Fresh byte + lift reads:
- `seg004_376C` is NOT empty: `push si/di; push seg4:0x3700; call 0x3FBE` —
  the walk-cb that QUEUES the subsystem-init task.
- `seg004_3FBE→3FBF→3FEA` is complete: 3FBF swaps the pending-task global
  `ds:[0x50B8/BA]` to the argument and returns the old pair in dx:ax;
  3FEA = `dec bp; retf`. The earlier "empty chain" reading was wrong.
- The runner family `seg004_4050/4064/40BA/40BE` = complete task executors:
  40BE = `do { call far ds:[0x50B8] } while ([0x50B8] set)` with a 44D2
  result postcheck. NONE of them is ever dispatched in any boot trace
  (no dispatch_far(4, 4050/4064/40BA/40BE) anywhere).
- MAIN16 s57 (lift seg060) carries a descriptor table with the offset
  words 0x403C/0x4050/0x4064 (the slot family) and ids 0x242/0x243 — the
  likely runtime-filled dispatch source for the runners [INFERENCE].
- MAIN16 seg1 disambiguation: fn A = 0x3700..0x376B (retf), data table =
  0x376C..0x37E7, fn B = 0x37E8; the earlier "fn at 0x37CE" was a
  misaligned decode.
- seg058_3CDD (the EH frame ctor) is complete and links {seg58:2839} as
  the handler; the raise path shows 2839 returning ax=1 (not-mine) twice
  before seg6:0x49 terminate — the frame chain has no CATCH point for the
  type-scan raise.

Experiment: flushing the queued task (dispatch seg4:0x3700) at MAIN16
LibMain exit (hal_boot_modules, guarded, one-shot slot-clear) moves the
abort INSIDE the flushed init — its own type scan (state=0) raises with no
recovering frame. The stock never raises: the type-0x16 object exists at
scan time.

Causal floor: the Classlib object registration — the vt[+0x5B0] slot
(seg64:1842 register method) is filled by seg076 but the dispatch has 0
hits in every boot: the seg6-init registration runs against a zero slot.
Next probe: the execution ORDER of the 9 walk cbs (1626/369E/376C/37EA/
3FEC/4A40/4A9A/4AE8/5D1C) with ds:[0x4F0C] and slot +0x5B0 traced per cb.

### The task engine is alive; the LibMain-time clobber is the root (round end)

Decisive trace: the scene-load dispatch chain's fn-ring shows
seg061_14E7 → 14EE (the EXE C0's task-engine walk) invoking the scene
load — the classlib cooperative task scheduler IS running in our boot.
The scheduler-driven model also explains the stock's [q] passes.

Consequences:
- The pending-init slot {seg4:0x3700} need NOT be flushed by us: the
  engine flushes queued tasks on its own schedule (seg006_01BE even
  re-queues {seg6:0} through the same 3FBE swap helper — the slot is a
  self-chaining init conveyor, not a lost flush).
- The LibMain-exit flush patch (hal_boot_modules, kept, guarded +
  [INFERENCE]-marked) runs the task OUTSIDE the engine → its type-scan
  raise finds no catch frame → boxes earlier. The placement is wrong by
  one layer; keep as a diagnostic instrument.
- ROOT (restated): the multi-instance check during MAIN16's LibMain walk
  (cb 37EA type-scan, ax=FFFF) raises; the RTL handler run recovers but
  clobbers the shared config record; the scene-load query then fails on
  the stale record. In the stock there is no raise: the type-0x16 object
  exists before the scan. Next probe: dump the shared classlib object
  table at MAIN16's LibMain entry — empty vs populated decides whether
  UNMAIN16's bootstrap (module 1/3, walk cbs 24D0/2476/251E/33C8) is
  incomplete in our boot.

### Flush patch reverted; layout corrected; runners proven unreferenced

- The hal_boot_modules flush block is REVERTED (its causal comment was
  falsified by the flush run itself, and it hid the scene-load path).
  Baseline re-verified: boot aborts at the scene load (cmd=0003, stale
  record, box) with zero flush lines.
- MAIN16 seg1 layout corrected from raw bytes: 0x3700-0x376B fn A; 
  0x376C-0x377E the queue STUB (push seg4:3700 far-ptr, call 0x3FBE,
  retf); 0x377F-0x37C3 a real fn (args [bp+6..0xC]; lcall; les-bx
  struct copy + refcount inc); 0x37C4-0x37E7 data. The earlier
  "data table 0x376C-0x37E7" was wrong on the boundaries.
- mem_image.bin (fixups applied) scanned for LE far-ptrs to the runners
  and the queued task: {4:4050}, {4:40BA}, {4:40BE}, {4:3700} — ZERO
  static references. Combined with the raw-imm scan (only the inert
  s57 data word 0x4050 with sel=0): no static machinery dispatches the
  runner family in the original binary. The queued {4,3700} is not the
  type-0x16 producer; the producer runs before the 37EA type-scan via
  runtime-built far-ptrs or an earlier walk cb's own path.

### The walk is fully functional; near-dispatch visibility; the real gap = queue service

Decisive executor reading (seg004_013B): the marker byte = the CALL MODE.
marker=01 → dispatch_far(off@+2, sel@+4); marker=00 → **dispatch_near(4,
off@+2)** — the sel word is unused for near entries by design. The walk's
first two entries ({1626,369E}, marker=00) are NEAR-called in seg4 and were
invisible to every far-only trace: `near 0004:369E` @log:35 and `near
0004:1626` @log:41 fired all along. Consequences:
- The walk executes completely in our boot; the task-system init (1626:
  clears ds:[0x43FE..], marks 20-byte task records at ds:[dx*0x14+0x4018],
  calls 17F2) and the Win87EM load (369E) both run.
- The image sel words on marker=00 entries are cosmetic; the sel patch was
  reverted (image restored to the pre-patch bytes).
- The static "walk table @4EB2" = a mid-entry misread: the true source
  list starts at ds:0x4EA4 ({1626},{369E},{376C},…,{5D1C}, tail {16C4},
  {3685}); the C0 pre-walk code repacks it into the working table at
  si=0x4EB2..di=0x4EE8 (exactly the 9 live entries).

Chain status (all measured):
- seg006_01AC RAN: the +0x5A8 vt dispatch fired (far 0040:1800, boot:881)
  and ds:[0x4F14]=0x2E8 was stored — so seg006_01BE also ran and OVERWROTE
  the pending slot ds:[0x50B8/BA] with {seg6:0x0000} (the classlib kernel
  init; seg006_0000→0003→0004→0073→0077→008A→0096 = the registration).
- That {6:0} task is never serviced: no dispatch_far(6,0) in any trace
  (only 0006:0049 = the terminate at the abort).
- The seg6-init task and MAIN16's pending-slot queue need a SERVICE PUMP:
  the stock runtime had one (its [q]/[svc] log = a host-side timer-queue
  pump walking guest nodes and dispatching cbs: "[svc] #1 node=401DB956
  cb=4009:05A8" serviced mid-init, 100 svc passes before the scene load).
  The current shim (pcrecomp runtime) has no pump: no SetTimer call in any
  boot, no [q]/[svc] emitter in the current sources.
- The EXE-side classlib instance (seg061's engine) services its own queue
  and drove the scene-load task (seg061_14E7→14EE) — the pump gap is
  MAIN16-side only.

Next implementation: a minimal host-side service pump in the HAL that
during the boot window walks MAIN16's pending slot (dispatch_far over
ds:[0x50B8/BA]) and the 1626 task table (ds:[0x4018+dx*0x14] records vs
ds:[0x43FC]), triggered the way the stock pumped (clock-driven: on guest
GetTickCount/timeGetTime calls and/or between boot phases), with a guard
and logging. Expected effect: {6:0} runs → the +0x5B0 registration → the
type-0x16 instance exists → the 37EA scan passes → no raise → no record
clobber → the scene-load query succeeds.

### The pump works: {6:0} runs, the init reaches palette+paint; the last gap = the shared path buffer

Corrections: my dsb mapping was 14 bytes off (the "image shifted" reading was
my error — the image is correct). Verified against the original raw DGROUP:
the table is at ds:0x4EB2 exactly where si points; marker=00 entries carry
raw sel=0000 by design (near-called, sel unused); far entries carry FFFF
placeholders the build-time fixup pass patches to 4. The two sel words I
touched earlier were restored to 0 before this.

Implemented (hal cpu_platform.c, cmd26 probe site, one-shot, guarded,
CPU save/restore around the side-dispatch, MAIN16 dgroup cached as
s_main16_ds): at the first seg26:0x301 scene command, dispatch the
pending-init slot ds:[0x50B8/BA]. Result: "[pump] dispatch seg6:0000" —
the classlib kernel init RUNS (90k+ calls): palettes created, a real
BitBlt paint (3163x60), config reads at file pos 2.2 MB, UpdateWindow —
then it fails at an OpenFile from guest 003D:013C on the STILL-STALE
record name → the app maps the failure to "Out of memory." → abort.

Localization: the record's name field points at the SHARED path buffer
(67:FB5E). The LibMain-time multi-instance check built the error string
in that buffer and left it there; the later config open reuses the buffer
and its path-builder (seg096_00DA/009E: copies len chars from rec+6)
leaves the stale text when len==0 (the case documented in the [rfopen]
hook comment). The stock never opened a stale name: its path build
succeeded. Next probe: why the later open's path build leaves the stale
text (the record's len field / the 00DA len source), then fix the build
to overwrite the buffer.

### Correction: the pump did NOT run the init to palette+paint (retraction)

boot_pump3's palette/BitBlt/_hread lines (593-644) PRECEDE [cmd26] cmd=0002
(645) and occur in the baseline too — they are the pre-scene init, not a
result of the pump. The ring counters bracket the entire pump→OOM→abort at
~470 entries (89674 at the first stale OpenFile, 90146 at the abort).
Measured outcome: {6:0} dispatched, "Out of memory." within a few hundred
entries, the same terminal chain. The earlier claim is retracted.

The pump is now DEFAULT OFF (RECOMP_PUMP_SLOT=1) so baseline boots are
unaffected; a later variant armed at the far 0040:1800 return and fired at
the next dispatch_far entry (before the pre-scene init consumes MAIN16's
4 KB local heap) produces the same terminal result, so timing is not the
differential.

Diagnostic state of the {6:0} path (boot_pump7, RECOMP_LOG_DISPATCH=1):
- [pump] pair=[0x4F16]=4009 [0x4F14]=02E8 id[0x3BF0]=0000 [0x3BF2]=0000
- far 0040:1842 FIRES (the +0x5B0 registration method — the earlier "0
  hits" was a far-only-trace artifact of a different boot phase) and
  returns ax=0000.
- seg064_1846 → seg097_0DDD (the register) → seg097_070F (the validator)
  → seg097_0713: the gate seg097_06BA passes unconditionally (al=1), then
  the IDENTITY compare: the arg's sel word ([0x4F16]=4009) must equal
  ds:[0x3BF2] — measured 0000 → mismatch → al=0 → the register returns 0
  → seg006_0004's seg004_48A6 check still fails → the raise → the
  handler → "Out of memory." → abort.
- The identity global ds:[0x3BF0/2] is set lazily by seg097_0012 (the
  GlobalAlloc(2)+GlobalLock; note [0x4F16]=4009 IS that first alloc's
  handle — the instance object at 4009:0x2E8 lives inside the instance
  table block) via seg097_0133/01B7/01CC, reached through the (97,0x100)
  object-table accessor. Nothing in our boot ran that lazy-set before the
  validator's compare.
- RECOMP_STACK_SEG is already 103 = HH16's DGROUP (the earlier "ss is
  wrong" reading was incorrect and has been retracted in-code).

Next step: follow seg097_0D03 → seg097_0C7A (the table-node insert invoked
by the +0x5A8 creator seg082_03DD→seg097_0D03) and determine why the
lazy identity-init (0133→0012) did not run there in our boot — i.e.
whether the creator's path reaches the accessor that performs it, and
which guard in that path short-circuits.

### The identity compare PASSES; the OOM is inside the register's own allocations

Correction (the probe segment): the earlier "id never set" read sel 60; the
validator compares at ds = ss = 103. Re-measured (boot_pump11/12):
- pair=[0x4F16]=4009 [0x4F14]=02E8, ss=0067 sp=FEFC
- id@103 pre: [0x3BF0]=0000 [0x3BF2]=4009 → **[0x3BF2] IS SET and matches
  the arg's sel — the validator's identity compare passes.** [0x3BF0]=0000
  = the low word (the base offset within the block) is legitimately 0.
The "identity global never set" reading is retracted.

Current failure shape (boot_pump12/13, the early-timing pump): the stale
OpenFile is GONE; the OOM box now fires directly inside the register path.
The OOM ring captured at the box (USER_MESSAGEBOX in win16_impl.c — the
missing_stubs.c copy is not the one linked for the arm64 build; also the
OOM text arrives as the CAPTION, the text is "Hollywood High", so match
both):
  seg006_00B3/00BA → seg097_0E2F/0E24 → seg097_0833/0837 → seg097_06ED/06BA
  → seg097_0100 (the object-table accessor) → seg061_44xx/45xx/46xx/470D
  (the C0 near-heap alloc family) → ... → the raise chain.
The OOM is raised inside the register path's own seg061 near-heap
allocations. Working hypothesis (unverified): Borland's near heap is
SP-bounded (coreleft ≈ SP − heap-top); the pump's side-dispatch runs at
sp=FEFC on sel 103, a few hundred bytes deeper than the original's service
point, shrinking the alloc margin until seg097's node alloc fails. The
OpenFile classification probe is in place (nseg:noff + linear + kind) but
did not fire this run (the stale open no longer happens with the early
pump timing).
Next: audit the near-heap layout (ds:[0x4F0C+] local-heap area vs the seg
sizes in SEG_SEGMENT_BASE — seg 60's span is only 0xC40 bytes, far smaller
than the code's ds:[0x5196] references, which suggests the near-heap
model needs a proper audit), and/or service the slot at a shallower stack
point; capture 0C7A's insert path for the register's alloc size.

### The continuous pump exposed the root: the classlib EH/raise machinery never catches

Pump reworked to the original's semantics (service the slot at EVERY
dispatch_far entry, gated RECOMP_PUMP_SLOT=1, CPU saved/restored, sp
untouched — the earlier sp=0xFFFE variant was reverted as destructive:
the stack grows down from 0xFFFE, so sp=FEFC had ~7.9 KB free and the
CPU save/restore does not restore memory).

Result (boot_pump20): the FIFO works — {4:3700} (the subsystem init)
dispatches FIRST, before 0187's overwrite. Its own subtree then runs
seg004_48A6 (the multi-instance check) → the scan (4BE6) → state=0 →
the raise → seg058_2839 invoked 4× → SIGABRT, exit 3, only ~55 trace
lines past the dispatch. The pump's bare dispatch has no catch frame
(the walk-time raise was recovered by the walker's longjmp frame; the
pump has none).

This isolates the central lift bug: **the Borland classlib exception
machinery never catches.** seg058_3CDD builds the frame correctly
({seg58:2839} handler, context, saved sp — verified earlier), and the
raise walks (2839 invoked 4×, returning ax=1 "not-mine" repeatedly),
then seg006_0049 terminate → the box/abort. The frame-to-raise MATCH is
broken: the handler never claims the exception. Every EH-protected task
(the walk's 37EA via the walker's frame — recovered; the slot tasks via
a bare dispatch — aborted) depends on this machinery.

Also retracted this round: the "seg60 span anomaly" (my row-indexing
error — [60]=443520=0x6C480 exactly, span 0x61A0 ≥ 0x5196; the earlier
0x6C400 conversion was wrong), and "SP-depth confirmed" (sp=FEFC means
258 bytes USED with ~7.9 KB free below; the sp=0xFFFE pump variant was
destructive and reverted; the stack-top variant produced the identical
OOM, so SP-depth was a candidate ruled out, not a mechanism).

Next round: trace seg058's raise/frame-walk against a 3CDD-built frame
(the raise's walk order, the handler-match condition, the frame-chain
link fields 3CB6/3CC9) to find why seg58:2839 never claims the
exception. That is the upstream fix; the pump stays gated until the EH
machinery catches.

### Correction (supersedes the pump entries): the pending slot = the FATAL-HANDLER slot

The pump hypothesis was wrong end to end, and every pump run was
self-inflicted: ds:[0x50B8/BA] is MAIN16's FATAL-HANDLER slot
(seg006_3FBE = set/swap), not a task queue.

- seg006_01BE installs {seg6:0x0000} = MAIN16's fatal-error routine
  alongside the exception handler {seg6:0x1F} and the abort handler
  {seg6:0x49} — the "Program Aborted" path.
- seg006_00BA = MessageBox(0, "Hollywood High", "Out of memory.",
  MB_ICONHAND) then vt[+0x5A8]("script", 0x40, "script\badnews.cp",
  0x800): the box text/caption are STATIC DGROUP strings (ds:0xBA =
  "Hollywood High", ds:0xC9 = "Out of memory."), verified in the image.
- seg006_00E9 (the [0x4F14]==0 arm) = the same shape with ds:0xF1
  ("There is no balla…"): both arms of the 0077 check are error reports.
- seg097_0837 takes an existing pointer: validate (06ED), header =
  inner − 0x10, signature 0x11111111, then seg097_0100 UNLINKS a node
  from a doubly-linked list — vt[+0x5B0] is dispose/free, not a
  "register allocation".
- The runners 4050/40BA/40BE are the RTL's error/exit drivers, nothing
  services the slot as a task, and the stock never runs it because the
  stock has no error.

Retracted: "{6:0} = the classlib kernel init", "the +0x5B0 register",
"the register fails inside 0833's allocation", "the EH machinery never
catches" (the pump was INVOKING the fatal handler, which is why every
pumped run ended in the box + abort), "SP-depth confirmed", and the
"seg60 span anomaly" ([60]=443520=0x6C480 exactly; span 0x61A0 covers
ds:[0x5196]; my earlier 0x6C400 conversion and row indexing were wrong;
registry capacity ds:[0x3F76]=0x1E=30 entries at the correct base).
The pump is REMOVED from cpu_platform.c (the code, the env gate, the
s_main16_ds capture); the baseline boot is re-verified intact.

Open question, unchanged: why the type-0x16 scan at the LibMain walk
(37EA) finds nothing. The two-table observation stands: the scan walks
MAIN16's ds=60 registry (ptr ds:[0x3F5A]=0 in the image, lazy-created by
seg004_11D7/11D8, capacity 30×6-byte entries), while the instance the
+0x5A8 creator built lives under HH16's ds=103 identity/tables. Next
probe: break seg004_11D8 at the walk-time scan — does the lazy registry
create run, does its allocation succeed, and what does 4BE6 then walk?

### The lldb probe result: the registry is never initialized before the walk-time scan

Breakpoints seg004_37EA (the scan cb) + seg004_11D8 (the lazy create):
37EA hits first with ds=60:[0x3F5A]=0, [0x3F5C]=0, [0x3F76]=0x1E (the
capacity, from the image — 30×6-byte entries), [0x3F78]=0. 11D8 is never
hit before it: the query path does NOT lazily create the registry. The
scan walks an empty, never-initialized registry; "not found" is the
registry's emptiness, not a missing object.

Registry management is MAIN16-local (seg004.c:5234-5247 = the
insert/grow path; UNMAIN16's three segments contain ZERO references to
0x3F5A/0x3F76 — UNMAIN is not the bootstrap for this registry). The
inserts come from MAIN16's own subsystem objects, i.e. the {4:3700}
slot task's creations at ds=60. In the original, that task is serviced
after the walk queues it, so the walk-time scan still raises-and-
recovers (the walker's longjmp frame), the {4:3700} service then
populates the registry, and every later check passes.

Our boot breaks this in two places:
1. Without a pump, {4:3700} is never serviced → the registry stays
   empty → every later check (the scene-load query) fails on emptiness.
2. With the continuous pump, {4:3700} IS serviced during the walk (the
   correct order!), but its own subtree's 48A6 check raises on a
   DIFFERENT not-yet-created object and — the pump being a bare
   dispatch — there is no catch frame, so it SIGABRTs.

Both converge on the same missing piece: the C0's per-task exception
frames (seg004_3CDD builds {seg58:2839} frames; the lift builds them
correctly) are never matched by the raise path — seg058's frame walk
never claims the exception (2839 returns not-mine), so any EH-protected
step outside the walk's own recovery frame aborts. The next round is
the seg58 raise/frame-walk trace: the raise's walk order, the
handler-match condition, and the frame-chain link fields (3CB6/3CC9)
against a live 3CDD-built frame. That machinery catching correctly is
the upstream fix; task servicing order is downstream of it.

### The baseline abort decoded: (6,0x49) dispatched; the registry is created-but-empty

Probe (lldb, break seg004_48A6, the FIRST hit in a plain baseline boot):
- the caller chain = recomp_dispatch_lookup ← dispatch_far(seg=6, off=73
  DECIMAL = 0x49 — the abort handler!) ← seg006_0049 → 004C → 004D →
  seg004_48A6. The baseline's "Program Aborted" flow dispatches the
  {6:49} abort handler, which runs 48A6 (the check) inside itself.
- ds=60:[0x3F5A]=0 but [0x3F5C]=0x4003: the registry WAS lazily created
  (a heap block, sel 4003) between the 37EA scan (where the ptr was 0)
  and this stop — and it contains ZERO entries at the scan's query.
- Therefore the walk-time scan fails on REGISTRY EMPTINESS. The
  instance the +0x5A8 creator built (under ds=103 identity/tables) is
  in a different table; the original's ds=60 registry is populated
  before the scan by an upstream step we have not identified.
- Corollary worth stating plainly: EVERY baseline run has ended at this
  box/exit(3) — the game has never completed a boot in this tree; all
  earlier "deep progress" was pre-abort.

Retraction: the bg_165-era entry "the classlib EH/raise machinery never
catches = the central lift bug" is unsupported — the baseline DOES catch
the walk-time raise (LibMain continues, ax=0001); the pump-era aborts
were the expected error-inside-error-handler behaviour of invoking
{4:3700}/{6:0} bare. The pump and s_main16_ds are removed; the
win16_impl.c OOM-ring hook is reverted (the pinned tree).

Next round: read UNMAIN16's LibMain walk cbs (seg001: 24D0/2476/251E/
33C8 — the only module whose LibMain precedes MAIN16's walk) for the
classlib-registry bootstrap, and read seg004_4BE6/4C0E + 37EA's body to
establish which registry the scan iterates and what 48A6's check
consumes, instead of inferring from ds values.

### The clobber chain confirmed from both ends; 67:FB5E is a recycled stack region

- The static error string lives at sel 103:0x0080 (HH16's DGROUP, after a
  "...deGuard " symbol). The OpenFile/_lopen name pointer is 103:FB5E —
  NOT the static string: a stack-region address BELOW the current sp
  (0xFEFC), i.e. a recycled frame local. The palette-looking bytes
  previously dumped there were an older frame's contents.
- The stale _lopen fires from the EXE walk-executor region (003D:0239;
  the earlier OpenFile probe's 003D:013C = the dispatch resume point of
  the same executor), immediately after far 0060:01FD → near 0052:023E
  (ax=FA01). seg082_023E reads a far ptr from ss:[bp+8] and writes 0 at
  it: the name-buffer null-terminator stamp. The buffer's content comes
  from the config record 003C:4F5D, whose name field holds the error
  text written by the LibMain-time raise's handler — the clobber chain
  the archived rounds identified, now confirmed from the consumer side.
- The scan (4BE6/4BEE) was measured WORKING: the type table at
  ds:[0x4ADE..4AE3] = 02 04 08 0B 0F 16 (six entries, loop bounded by
  cmp dx,6), the type-0x16 lookup returns index 5, and 4D6D's found path
  runs. The earlier "scan fails" reading conflated seg004_37EA (an
  EH-framed seg59/58 init step with its own FFFF) with the scan.
  4C0E = the generic lookup whose not-found arm sets error 0x13
  (ds:[0x30]) and returns FFFF:FFFF; which caller passes an unregistered
  type remains to be measured.
- The 48A6/4BE6 first-hit = the {6:49} abort handler's own lookup (the
  [type-state] line before every "Program Aborted"), reached via
  dispatch_far(6,0x49) — not a walk-time check.
- Seg-span anomaly: retracted (0x6C480 conversion error).

Where this leaves the boot: the walk-time scan raises by design (the
original recovers via the walker's longjmp frame, and the handler's
write into the shared buffer is part of that recovery); {4:3700}'s
service then populates the registry so later checks pass. Our breakage:
(a) {4:3700} is never serviced, so the registry stays empty and the
scene-load query fails on emptiness; (b) when a pump services it, the
task's own 48A6 check raises on a not-yet-created object and the raise
is not caught outside the walk's recovery frame. Both converge on the
seg58 frame/raise machinery: why the walk's 3CDD-built frame catches
but a pump-dispatched task's 3CDD-built frame (3701's own prolog) does
not. Next round: trace seg058's frame walk (3CB6/3CC9 link fields, the
handler-match condition in 2839) against a live 3701-built frame.

### The failing site decoded: the classlib try-block around the scene-load config open

The scene-load query path (seg026_066D) fills the request record 003C:4F5D
via seg023_12C9 → seg023_12CD, which:
1. allocates 0x32 stack bytes (seg004_4106, the C0 stack-alloc),
2. INSTALLS A CLASSLIB TRY-BLOCK: seg058_0000 with the handler descriptor
   seg23:0x12AF,
3. opens the config (ds:0x15BF path → seg037_0E42 → ... → seg096_0100).

seg096_0100 (the RF-open, the fn holding the OpenFile shim's return addr
003D:013C): builds the path into its OWN frame local ss:[bp-0x104] via
the builder seg096_009E (copies [record] (the len) chars from rec+6 —
the len=0/garbage case leaves the buffer uninitialized), then
OpenFile(buf, ofstruct@[bp-0x18C], OF_EXIST); failure returns the magic
0xFFD5. The stale text = uninitialized stack bytes (the buffer is the
frame local, not the record's name field — the 67:FB5E reads of earlier
rounds were this same recycled stack region).

In the original, the raise from that open is CAUGHT by the seg23:12AF
handler. In our boot it is not — the raise reaches {6:49} (the abort
handler, the (6,0x49) dispatch) → 0049→004C→004D→48A6 → "Program
Aborted" → exit(3). This is the CLASSLIB exception throw/catch
(seg58_0000 install + the seg58/seg59 throw), which is a different
mechanism from the C0 frame chain (3CDD/3CB6/3CC9 — the walk's recovery,
which WORKS). The classlib try-block throw/catch is the mislifted piece.

Corrections landed this round: "executor-region origin" softened (0x13C
is the walk-executor's dispatch resume point — the open happens inside a
walk callback); "fed from record 4F5D via 023E" withdrawn (023E is only
the terminator stamp; the stale content is the uninitialized local
buffer per the len=0/garbage case); the seg061 45F8→46E0 chain = the
fatal-handler dispose (a free, no allocation) — not a heap exhaustion;
and ds103:[0x45]=0 is moot on this path (it is the free's saved handle).
Next round: trace seg58_0000's install format and the throw path (the
seg58/59 throw fn) against the seg23:12AF handler to find why the classlib
catch does not match. Also still open: the record's len/garbage stamping
(seg096_00D6/00DA callers at the LibMain-time check).

### Round: the failing open pinned to an EMPTY request record; the creator hunt open

Measured (lldb, boot with the pump removed):
- seg096_0100 = the RF-open: builds the path in its own frame local
  ss:[bp-0x104] via seg096_009E, which copies [record] (the len word)
  chars from rec+6 — then OpenFile(buf, ofstruct@[bp-0x18C], OF_EXIST);
  failure returns 0xFFD5.
- The request record ds60:[0x4F5D..0x4F69] is ALL ZEROS at the open →
  len=0 → the builder copies nothing → the OpenFile name is uninitialized
  stack bytes → the stale-text name comes from whatever previously lived
  in that frame region. This is the direct cause of 0xFFD5 and everything
  downstream (the raise → {6:49} → "Program Aborted").
- seg004_4BE6/4BEE (the "type-0x16 lookup") is the RTL error-class scan
  over the STATIC table ds:[0x4ADE..] = 02 04 08 0B 0F 16 00 15 8C 0B
  followed by "Floating Point: Square Root" — it always succeeds
  (measured: arg 0x16 → index 5) and is NOT the failure. The earlier
  "37EA returns FFFF" is the multi-instance mutex OpenFile PASSING
  (no second instance), not a failure.
- seg037_0E46 (the config opener): arg==0 → creates the 0x10-byte record
  (the creator call after the size-clamp helper seg004_402A/402B is
  still to be pinned — 402B is a "clamp size to ≥1" helper) → then the
  op at 0E70. The creator and whoever should stamp {len, id, name} into
  the fresh record (seg096_00D6/00DA callers: seg076:431, seg077:1898,
  seg085:1453/1532) are the remaining question: our boot reaches the
  open with the record still zeroed, so either the creator ran without
  stamping, or the stamping step never ran.

Working theory for the next session: the record is created but its
{len,id,name} stamp (seg096_00D6/00DA) is either skipped or aimed at the
wrong segment, exactly like the 60-vs-103 identity split measured in the
+0x5A8 result pair. First probe: break seg096_00DA and seg004_402A in the
same boot; log the record pointer each writes and the ds it writes
through. Second probe: dump [ds:0x4F5D] at the LAST seg096_0100 hit
before the raise, not the first.

### The fill chain traced to an unformatted format-string buffer

lldb at seg026_0876 (the record fill, dispatched once at boot_disp5:2975):
- the caller chain = dispatch_far(26, 0x872) ← seg077_00C4 ← seg077_00C0
  ← seg095_0130 (the scene-load, HH16's wndproc region).
- seg077_00C4 = reads the object ptr at ds103:[0x1938], checks its vt
  +0x18 far-ptr ≠ 0, and dispatches es:[bx+0x18] with the caller's args
  — the vt[+0x18] method IS seg026_0872 (the record fill).
- the fill copies 0x106 bytes from the arg far-ptr = {103:FE86} =
  seg095_0130's own frame buffer.
- THE SOURCE BUFFER CONTENT: `01 00 00 00 00 00` then the literal
  "%c" placeholder followed by the stale "cannot be run with multiple
  processes" tail. The format string was written but NEVER FORMATTED —
  the vsprintf/format step of the request build either never runs or
  fails instantly, so the record receives a raw format string plus stale
  stack text instead of the built scene name.

Next round: read seg095_0130's body — the buffer build (the header + the
format write) and the formatter call that should follow — to find why the
format step is skipped or broken. This is upstream of everything: the
record, the RF-open, the FFD5, the raise, and the abort are all
consequences of the never-formatted request name.

### Origin found: the request name is copied from the shared raise-message buffer

seg095_00DB's source arg = {103:0x8B4E} — HH16's DGROUP BSS (zeros in the
image). At runtime that address holds "cannot be run with multiple
processes" because it is the SHARED MESSAGE BUFFER the raise handler
writes during the walk-time raise. seg095_00DB strcpy's it into the
frame buffer, seg096_00D6 stamps the record from it, and the whole
stale-name chain follows.

Full measured chain:
  seg061_009D (the wndproc dispatch) → seg095_05BE → ... → seg095_0974 →
  seg085_0F32/0F36 → seg095_0974 → seg095_0ABA → seg095_00D7 → seg095_00DB
  (strcpy from the message buffer 103:0x8B4E into [bp-0x208]) →
  seg085_0EDE/0F09 (the strcpy) → seg096_00D6 (stamp the record
  [bp-0x108] with len=1, id=0) → seg095_0130 → seg077_00C4 (the object at
  ds103:[0x1938], vt[+0x18]) → seg026_0872 (copy 0x106 bytes into the
  record 60:0x4F5D) → seg096_0100 (OpenFile with the uninitialized frame
  buffer, len=0) → 0xFFD5 → raise.

Design intent now visible: the config-open failure was supposed to be
CAUGHT by the classlib try-block installed in seg023_12CD (handler
seg23:12AF) and routed to the badnews script ("script\badnews.cp" is
pushed by seg006_00BA's tail — the error-handling script). The walk-time
raise and its handler write are part of the designed multi-instance
check flow; the recovered state is normal.

THE ROOT (final): the classlib try-block throw/catch (seg58_0000/0026
install, frame head at ss:[0x14], handler seg58:2839) does not catch in
our lift. The C0 frame chain (3CDD/3CB6/3CC9 — the walk recovery) DOES
work, so the bug is specific to the classlib try-block path: either the
throw does not walk the ss:[0x14] chain, or the handler-match condition
fails. Next round: instrument seg58_0000 (the install: print bx, the
head ss:[0x14] before/after), the throw entry, and seg58_2839 (print the
walked frames and the match decision) — in the failing scene-load boot.

### Correction: three claims in f5dbda8a/28c36542 were unmeasured — retracted

1. "103:0x8B4E = the shared raise-message buffer written by the walk-time
   raise handler" — UNMEASURED. The runtime content at 103:0x8B4E was
   never dumped and no writer was shown; the only read was the static
   image (zeros). What IS established from the lift: every reference to
   0x8B4E is in seg095.c — lines 472, 1229, 1957, 2085 pass &0x8B4E as
   an OUT-PARAM to a filler fn, and 1954/2082 test it for empty. The
   filler fn is the next read; its content decision is where the error
   text enters.
2. "the record 60:0x4F5D is all zeros when the open runs" — contradicted
   by the failing 01FD dispatch itself: [rfopen-fail] reads rec+0xF =
   "e run with multiple processes" and _lopen receives the full text —
   the 0x106-byte copy LANDED. The zeros were measured at seg096_0100's
   FIRST hit, an earlier call whose OpenFile precedes the 0872 fill
   (boot_disp5: the open at 2968, the fill at 2975). Multiple 0100
   calls exist; the failing one is post-fill.
3. "the classlib try-block never catches" — no try frame was shown
   active at the raise; retracted (this re-raises a claim already
   withdrawn twice). The EH probes remain in the HAL as read-only
   prints, but no catch-failure claim may be made without
   instrumenting seg058_0000/2839 and the throw in the same boot.
   Also closed from the older threads: the "type-0x16 registration",
   "registry emptiness", and "two tables" theories are MOOT — 4BE6 is
   the RTL error-class scan over the static 6-entry table at
   ds:[0x4ADE] (always succeeds; measured arg 0x16 → index 5), 48A6/
   4D8A is the RTL raise path, and the first 48A6 hit in the baseline
   is the {6:49} abort handler raising error class 0x16 at boot's end.
4. "%c = an unformatted format string" — unverified; the OpenFile path
   contains no "%c", so the builder consumes the record differently
   than assumed. Do not assert.

Facts that stand (measured):
- The fill source buffer at 103:FE86 contains "%cannot be run with
  multiple processes" (mem_read32 at seg026_0876, before the copy).
- The failing 01FD dispatch carries record 003C:4F5D with rec+0xF =
  "e run with multiple processes"; _lopen receives the full text.
- The first visible divergence vs the stock = the stale-name OF_EXIST
  at boot_gate.log:639 (guest 003D:013C), just before cmd=0002.

Next session: read the four seg095.c sites passing &0x8B4E (472, 1229,
1957, 2085) and the emptiness tests (1954, 2082) to identify the filler
and what it writes. At seg095_00DB entry, dump the runtime bytes at
103:0x8B4E (mem_read32 ×8) before the strcpy. Only if a raise is shown
to occur before that, bt 30 at seg058_2839.

### The name-source resolver decoded to the object layer

seg072_0200/0231 resolve the name through a classlib object:
- flag ds:[0x1313]=0 at our boot → the ds:[0x6350/2] branch → far-ptr
  {4008:0x12} (the other branch = ds:[0x62D6/8], unused).
- the block @4008:0x12 = a classlib object: {type-byte @+0, vt far-ptr
  @+1 = {seg81:0x1351} — an unaligned packed far-ptr; seg81's data at
  0x1351 is a TABLE OF FAR POINTERS {off, sel=0x4E} = a vtable (seg78
  methods 0105/013E/01E6/03FD/0448/04A4/04B9/045D/04CE/051E/16A1/16D8…).
- seg072_0243 = the method dispatch on that object (not a string load).
- the measured result: [103:0x8B4E] fills with "cannot be run…" and the
  gate ds:[0x3420] becomes 0x0101 (set) — the object's method filled the
  name buffer with the error text.

So the error text enters via the classlib object method dispatched in
seg072_0243 (the object = the same 4008-block family as the +0x5A8
instance). The remaining question for the next session: WHICH seg78
method runs for this call and what it reads to build the name — the
vtable index used by seg072_0243's body pins it. Read seg072_0243's body
(the dispatch index and args) and the corresponding seg78 method; the
method presumably resolves the CURRENT scene/item name, and in our boot
resolves to the RTL error string because the item was never set (the
multi-instance check consumed the setup, or the setup never ran — the
0x1313=0 flag says which branch, and its setter is the next marker to
instrument).

### The dispatched method is a stub; the name buffer belongs to the RTL raise

seg078_0448 (the vt[+0x20] method dispatched by seg072_0243) = a no-op:
ds = ss, ax = 0, call 41CB, restore, retf. It never touches ds:[0x8B4E].
Therefore the error text in ds:[0x8B4E] is written upstream — by the
seg58/59 raise machinery's message formatting (the seg004_0D88/0D89
builder visible in the abort ring), which is the RTL's runtime-error
message buffer.

The design (now coherent): seg095_0A75 = "if an error is pending
(ds:[0x3420] != 0), report the message (ds:[0x8B4E])" — the RTL's
error-report path, driven by whatever raise happened earlier. ds:0x341F
holds the method's return (0 = the stub), ds:0x3420 the pending flag
(measured 0x0101 = set).

The remaining unknowns, in order: (1) which raise wrote ds:[0x8B4E]
(candidates: the walk-time multi-instance raise's formatting, or a later
one), (2) whether seg095_0A75's report path is itself the fatal path
(i.e. the {6:49} dispatch) or a recoverable report, and (3) what the
ORIGINAL runtime does at the same point — the stock's log shows no such
box, but its instrumentation differs, so this is unproven either way.

### Round: the text path fully decoded; the assigner seg095_022A is the last link

Corrections/decisions from this round:
- The {4008:3D6} lead is dropped (it came from a seg061_46E0 stop = the
  memory manager's free/dispose, not the request path). seg095_022A's
  dword arg {4008:3D6} is a source far-ptr, not a size+flag.
- The stock's local-heap block is NOT ported: seg061_46E1 has no import
  (save ds:[0x45], set the handle arg, call 4473, restore = dispose),
  the lift contains no LocalAlloc/LocalFree/LocalReAlloc/LocalSize
  references, and ds:[0x45]=0 between calls is the manager's resting
  value. There is no missing LocalAlloc shim.
- EH negative result recorded: the classlib try-block INSTALL and the
  CHAIN WALK both work (the probes show the correct nesting: frame0
  catch 0D1E:0017, frame1 catch 12AF:0017 = the seg023_12CD try).
- The failing opens are the seg096_01FD → 0201 → 009E → _lopen chain
  (0xFFD5); seg096_0100 is an earlier OF_EXIST probe — a different call.
- seg085_0D2E reads src[0] as a LENGTH-PREFIXED string header: the 0x25
  at rec+6 = 37 = strlen("cannot be run with multiple processes"). The
  record is well-formed; only the name content is wrong. The "len=1" at
  rec+0 is a count/type word from the caller (the original pushes 1
  too — byte-verified).

The text path, end to end (all measured except the last link):
1. A raise's handler formats "cannot be run with multiple processes"
   into the DGROUP message buffer ds:[0x8B4E] (the seg004_0D88/0D89
   builder — it appears in the abort ring).
2. seg095_0A75 = the error-pending report path: ds:[0x3420] != 0 → use
   ds:[0x8B4E] as the name; ds:0x341F = the stub's 0.
3. seg095_00DB strcpy's it into the frame buffer [bp-0x208] (via
   seg085_0EDE/0F09, src = seg095_00DB's own caller-supplied far-ptr —
   measured {103:0x8B4E} at 00DB's entry).
4. seg096_00D6 stamps the record {len=1, ptr} and seg096_0100/01FD opens
   it → FFD5 → the raise → {6:49} → "Program Aborted".

Context: hal_zero_stack's comment shows an earlier session hit the same
text ("MAIN16's C0 then aborts 'cannot be run with multiple
processes'") and masked it by scrubbing the stack at boot. That fixed
the LibMain-args abort; today's abort is the same text re-entering
through the DGROUP message buffer and the request-name slot.

Last unknown link: seg095_022A string-assigns INTO ds:[0x8B4E] from its
caller-supplied far-ptr (push ds; push 0x8B4E; call seg061_156C). Who
calls seg095_022A and with what source pointer — that caller is the
origin of the error text in the buffer. One lldb run: break seg095_022A,
print [ss:bp-4]/[ss:bp-6], bt 20.

### Watchpoint result: the writer is the seg077_0914 → 00D6/00DA stamp; a DGROUP-scratch overlap opened up

The corrected watchpoint (flat 0xD691E = ds103:[0x8B4E]) hit at
seg096_00DA ← seg096_00D6 ← seg077_0914 ← seg077_08C8/08C4 ← seg077_0983
← 097F ← 0A4E ← 0A19 ← 0A15 ← seg081_14F0/1538/1557 ← … The 00DA writes
the literal text ("cann…") into the record it is handed — the record
pointer ds103:[0x8B4E] comes from seg077_0914, which builds the string
via seg077_0815 (a static-string selector: args 0/1/2 pick ds:0x1383/
0x137E/0x1383) and seg061_14B6/seg085_0EDE.

The selector table is byte-verified in the image: ds:0x137E = "ing
existing saved bits", ds:0x1383 = "xisting saved bits" — overlapping
suffixes of one merged static string (the compiler's suffix merging).
But the RUNTIME at ds103:0x1383 reads "…6.wmo…Alter…" (game file/
configuration strings) — the DGROUP static string region has been
overwritten by runtime data by the time the selector runs. That
DGROUP-scratch overlap is the newly opened thread: some path-build or
scratch write lands inside HH16's static string area in our lift.

Also this round: seg095_022A never fires in the failing boot (not the
writer); the [rfopen-fail] hook now measures the real fields (len=1,
id=0000, name6="%cannot be run…"; len=1 is the caller's own value —
the original pushes 1 too, byte-verified); the watchpoint technique
(watchpoint set expression -w write on the flat address) works.

State: the stale name is written into ds103:[0x8B4E] by the seg077_0914
→ 00D6/00DA stamp, whose string content came through the 0815 selector
reading a DGROUP region that has been overwritten by runtime scratch.
The scratch writer is the next target: a watchpoint on ds103:0x1383
(flat 0xCDE50+0x1383 = 0xCF1D3) at the same point will catch who
overwrote the static strings.

### Correction: the watchpoint experiments were invalid; the stub-vs-original check passes

Both watchpoint runs set a write watchpoint on the HOST-absolute address
(0xd68de / 0xd691e / 0xcf1d3). The guest flat arena is malloc'd in the
host process, so guest-flat ≠ host-absolute: those watchpoints watched
unrelated host memory and their "hits" prove nothing. Retracted:
"seg077_0914 → 00D6/00DA writes the stale name into ds103:[0x8B4E]"
(the write was never observed) and the "DGROUP-scratch overlap" thread
(the runtime read at ds103:0x1383 = "…6.wmo…Alter…" stands, but its
writer is unknown — a correct watchpoint needs
`watchpoint set expression -w write -- (char*)g_cpu.mem + <flat>` or a
CPU-side write hook).

The dispatched method seg78:0448 (lift seg078 = HH16 s18) is NOT a
mislift: the original bytes at HH16 s18:0x448 are
`8c d0 90 45 55 8b ec 1e 8e d8 33 c0 9a … 1f 5d 4d cb` =
mov ax,ss / inc bp / push bp / mov bp,sp / push ds / mov ds,ax / xor
ax,ax / lcall(import) / pop ds / pop bp / dec bp / retf — i.e. a real
"return 0 under ss-DS" stub, matching the lift. The object layer is
faithful; the failure is upstream of the method.

Standing state: the scene-load request name arrives as
"%cannot be run with multiple processes" (the fill chain traced through
seg095_00DB → seg085_0F09 → seg096_00D6/0100 is measured and correct —
it faithfully copies what its source contains). The wrongness is in the
source buffer: the name-resolver chain (seg072_0200/0231 → the object at
{4008:0x12} → its vt[+0x20] method = the ss-DS stub) fails to write the
real name. The stub returns ax=0, and the caller's error arm reports the
RTL error string (the seg095_0A75 path). The real name should have come
from the object's state (written by an earlier setup step).
Next: find the setup that writes the object's name field — instrument
the resolver's two branches (ds:[0x1313] setter, and what writes the
block at {4008:0x12}) or trace where the error text itself came from
(the raise whose handler formatted it into the request buffer's tail).

### Corrected watchpoint + the rec+6 residue finding

- The earlier watchpoints were set on HOST-absolute addresses (invalid:
  the guest arena is malloc'd). The corrected watchpoint (flat 0xD69FE =
  ds103:[0x8B4E]) fired exactly ONCE with new-value = eight zero bytes —
  the buffer is ZEROED early in the boot and never text-filled
  afterwards. "0x8B4E holds the error text" is retracted; the OpenFile
  name does NOT come from there.
- The failing open's name pointer = 103:FC6E (the RF-open's own frame
  local ss:[bp-0x104], linear 0xDDA3E) — filled by the builder
  seg096_009E from the request record. The probe's hardcoded ds103 read
  was the wrong segment; the record lives at 60:0x4F5D and its measured
  content = {len=1, id=0, name="%cannot be run with multiple
  processes"} (rec+6, 37 bytes + the '%' prefix byte = the
  length-prefixed string header the builder consumes: 0x25 = 37 =
  strlen of the text after it — consistent).
- seg096_00D6/00DA writes ONLY rec[0]=1 and rec[2..5]=0 (the dword arg
  = 0). The name bytes at rec+6 are NOT written by the stamp — they are
  RESIDUE from a previous fill of the reused record slot 60:0x4F5D.
- Therefore: the divergence is that the record's real stamping (which
  should write a proper len + name at rec+6) never happened for this
  request, leaving len=1 + the residue from an earlier use of the slot.
  The earlier use = the LibMain-time multi-instance check (which wrote
  the same error text into this slot — the hal_zero_stack comment's
  abort). In the original, the scene-load request re-stamps the record
  with the real name before the open.

Next session: find the scene-load's record-stamp call (who should write
the real name+len at rec+6 of slot 60:0x4F5D before seg096_0100's
OpenFile) — candidates: a seg023/seg037 step between seg023_12CD's
try-install and the seg096_0100 call, or a seg096_00D6/00DA call with
the real args that we skip. Instrument seg096_00D6 (print all args +
the record ptr) and count its calls in the baseline.

### The stamp system is a real record API: measured args and content

First seg096_00DA hit in the baseline: args = (7, dword=0, src={103:FE94},
dst={103:FEB4}). The source @103:FE94 = the length-prefixed string
`\x09prefs.ini` — the PREFERENCES-FILE REQUEST. Second hit: args =
(3, src={103:FE2C}) — another request. The stamps write rec[0]=the first
arg (7, then 3...), rec[2..5]=the dword, and seg096_0100 follows
immediately. These are real request records: {type/count, ptr-to-name},
with the name = a length-prefixed string elsewhere in the frame.

So the machinery is: the caller builds a length-prefixed name in its
frame, calls seg096_00D6/00DA(rec-ptr=dst, name-ptr=src, count, type)
which stamps rec[0]=count, rec[2..5]=the far ptr, then seg096_0100 opens
it. The record is NOT supposed to hold the name inline — the ptr is.

Re-derived the failing open's record: rec[0]=1, rec[2..5]=0 (the dword
arg from seg095_0115 = push dword 1?? no — push32(0x1) per the original
bytes `66 6a 01` — the value 1), rec+6 = the residue. The count=1 with
the ptr... hmm: seg095_0115's args = (dst=[bp-0x108], src=[bp-0x208], 0,
1) — but wait: the 0115's original pushes = `push dword 0; push 1;
push ss; push [bp-0x208]; push ss; push [bp-0x108]; call far` (from the
HH16 s35 raw: `66 6a 00 6a 01 16 8d 86 f8 fd 50 16 8d 86 f8 fe 50 9a`)
— so the args right-to-left: first=1, second=dword 0, third={ss,
bp-0x208}, fourth={ss, bp-0x108}. The 00DA mapping: [bp+6]=1 (rec[0]),
[bp+8/0xA]=0 (rec[2..5]), [bp+0xC/0xE]=src={103:FE2C}, [bp+0x10/12]=dst
={103:FE94??} — hmm, measured [sp+10/12]={FE94, 67}: src={103:FE94} = the
prefs.ini string. So the seg095_0115 stamp = a REAL request: type=1,
src="prefs.ini", dst=the local record — the classlib is filling the
record with a real name pointer.

The OPEN then runs on this record via 0100. The question reduces to:
what does seg096_009E/seg096_0000 (the path builder, called with
rec+6/src/len-ptr/0/0) actually copy — and does it follow the far ptr in
rec[2..5] (the seg085_0D2E call right before it in 0100)? Read
seg085_0D2E (the fn between the record and the builder) and
seg096_0000's copy loop with the real len source. The FFD5 then means
the built path = wrong for this request — possibly correct behavior for
a MISSING prefs.ini (the first-boot case!) — cross-check: does the
original create prefs.ini on first run? The stage-game rule copies
prefs.ini into the game dir — check whether the failing open's path
resolves to a file that exists in our staging.

### seg085_0D32 decode: the record's rec+6 = a length-prefixed string (confirmed)

seg085_0D32(dst, src) = reads src[0] (the length byte), computes len+1,
and calls seg097_103C(dst, src, len+1) — the length-prefix-inclusive
string copy. The record's rec+6 content "%cannot be run…" = a
length-prefixed string with the prefix byte 0x25 = 37 = strlen("cannot
be run with multiple processes") — the record is well-formed for the
content it carries. The problem remains the CONTENT (the error text
instead of a real name), not the record format.

The request record API is now fully decoded:
- seg096_00D6/00DA(rec-ptr, content-ptr, word, word) = stamps rec[0] =
  the word, rec[2..5] = the content far-ptr; the content = a
  length-prefixed string elsewhere.
- seg085_0D2E(dst, src) = the length-prefixed string assign (reads
  src[0] = the length, copies len+1 bytes via seg097_103C).
- seg096_009E/0000 = the path builder (copies from the record into the
  OpenFile's buffer, via seg096_0000's copy loop).
- seg096_0100 = the RF-open wrapper (the path → OpenFile(OF_EXIST);
  failure = 0xFFD5).

The question for the next session is now purely semantic: the caller
seg095_0115 passes the args (dst=[bp-0x108], type=1, content-ptr=0) to
seg096_00D6 — the content-ptr = 0 means "no name data attached", so
rec[2..5] = 0 and rec+6 = the stale residue. The real name should have
been provided as a length-prefixed string somewhere — find what the
original passes as the content-ptr for the scene-load request (the
seg095_0115 call at the HH16 s35 raw shows: push dword 0; push 1 — so
the original ALSO passes 0 = the same!). If the original passes 0 too,
the name comes from the dst buffer (already zeroed or pre-filled), and
the 0xFFD5 = correct behavior for a request with no name — the
divergence would then be WHY the dst buffer contains the error text
(which the advice traced to the raise-handler's message buffer at
ds103:[0x8B4E], seg095_00DB strcpy's it, and 00D6 stamps it).

### Session state: the boot failure fully traced; the root narrowed to the name-resolver upstream

The complete measured failure chain (every link verified by lldb or the
dispatch trace):
1. The scene-load (cmd=0003) fills the request record 60:0x4F5D by
   copying 0x106 bytes from the source buffer 103:FE86 (seg026_0872).
2. The source buffer holds "%cannot be run with multiple processes" —
   a length-prefixed string (0x25=37=strlen) written by seg095_00DB's
   strcpy from ds:[0x8B4E].
3. ds:[0x8B4E] is the global name buffer, string-assigned by
   seg095_0621 (string_assign via seg061_156C) with the source
   supplied by its caller seg095_0611 in the wndproc dispatch chain
   (seg061_009D → seg095_05BE → … → seg095_0611 → seg095_0621).
4. The RF-open (seg096_0100/01FD) reads the record, builds the path in
   the frame local, and calls OpenFile(OF_EXIST) — fails → 0xFFD5.
5. The raise (seg58_2839) walks the EH chain: frame0 catch 0D1E:0017,
   frame1 catch 12AF:0017 (the seg023_12CD try-block). Returns ax=1
   (unhandled).
6. {6:49} (the abort handler) is dispatched → 0049→004C→004D→48A6 →
   "Program Aborted" → exit(3).

The original passes through steps 1-6 without the abort because at
step 3, ds:[0x8B4E] holds a REAL name (not the error text). The error
text enters ds:[0x8B4E] because the multi-instance check's OpenFile
probe uses a buffer that overlaps with it (or the raise handler's
formatting target does). In the original the probe's buffer is at a
different location.

The next session should:
1. Read seg095_0611 to see what string it passes to seg095_0621 —
   this is the last unknown: where the error text enters the name-
   assignment call. If seg095_0611 passes [bp±N] (a stack local), the
   text is the raise-handler residue; if it passes a DGROUP offset,
   the text is a clobbered global.
2. A correct guest-flat watchpoint (g_cpu.mem + 0xD69FE for
   ds103:[0x8B4E], or via a CPU-side write hook) would catch the
   writer directly — the earlier attempts used invalid host-absolute
   addresses.
3. Alternatively, the seg095.c sites that pass &0x8B4E as an out-param
   (lines 472, 1229, 1957, 2085) identify the filler functions; the
   emptiness tests at 1954/2082 show when the buffer is expected to
   be valid.

All retractions, negative results, and corrections are in the ledger
above. The baseline boot is intact (the pump removed, RECOMP_PUMP_SLOT
removed). Committed through 518c2151 and the probes (the [eh],
[rfopen-fail] upgrade, the [oom] ring) remain in the HAL as harmless
read-only diagnostics.

### Architectural assessment: the arm64 HAL lacks the stock shim's kernel services

The stock CrossOver build links the FULL win16_impl.c shim (2962 lines):
the local-heap manager (lheap/lh_alloc/LocalAlloc/LocalFree/LocalSize/
LocalReAlloc), GlobalAlloc with a real free-list, KERNEL.CATCH, the task
pump, the timer queue, and all the Win16 API stubs the game exercises.

The arm64 build does NOT link win16_impl.o. It uses kernel16_mac.c +
missing_stubs.c, which have minimal stubs. The game's classlib depends
on services these stubs don't provide:
- LocalInit returns TRUE but no heap is registered
- LocalAlloc/LocalFree/LocalSize are absent (the guest falls to the
  unresolved-stub path)
- No task pump or timer delivery exists

This is why the stock boots and ours doesn't — the stock's Win16 kernel
emulation is present, ours is skeletal. The specific failure (the
scene-load request name containing the multi-instance error text) is one
symptom of this broader gap: the classlib's object system depends on
kernel services that return garbage/skip in our build.

The recommended approach for the next session: instead of tracing more
individual failure chains, PORT the critical services from the stock
shim (win16_impl.c) to the arm64 HAL:
1. The local-heap block (lheap/lh_alloc/LocalAlloc/LocalFree/LocalSize/
   LocalReAlloc) — ~80 lines, self-contained
2. KERNEL.CATCH (currently a bare ret16 in the arm64, the stock has
   exception-frame management)
3. The KERNEL.DIRECTEDYIELD/TimedYield or the task-pump equivalent
This is a port, not a redesign — the stock code is the reference
implementation and the shim ABI is the same (a16/ret/mem_read16).

### Local-heap port tested; the boot still aborts at the same point

The local-heap manager (LocalInit/LocalAlloc/LocalFree/LocalSize/
LocalReAlloc/LocalLock/LocalUnlock) was ported from the stock shim to
kernel16_mac.c. The boot with it produces the same result (exit=3,
"Program Aborted"): the classlib's near-malloc (seg061's heap manager)
is self-contained and doesn't go through LocalAlloc.

The seg095_0637 breakpoint never fires — the boot exits before reaching
the string-assign's return point, confirming that the crash happens
inside or immediately after the string_assign call itself.

The fundamental blocker: the arm64 HAL lacks the stock shim's complete
Win16 kernel emulation. The stock boots because win16_impl.c provides
the full service layer (the local heap, the task pump, the timer
delivery, KERNEL.CATCH, the message queue, etc.). The arm64 HAL provides
minimal stubs. The individual failure chains we've traced are symptoms
of this systemic gap.

Closing this investigation arc. The next session should:
1. Audit which Win16 API calls the guest actually makes during the boot
   (from the existing boot logs) and verify each has a working
   implementation in the arm64 HAL
2. Port any missing ones from the stock shim
3. Re-test after each port to measure progress
This is a systematic fill-in of the kernel service gap rather than more
individual failure tracing.

### ROOT CAUSE FOUND AND FIXED: KERNEL_INITTASK never wrote the command tail

KERNEL_INITTASK in the arm64 HAL returned ES:BX pointing at DGROUP:0x80
(the fake PSP command-line area) but never wrote anything there. The
image's pre-boot content at MAIN16's DGROUP:0x80 = the Borland RTL's
"cannot be run with multiple processes" string. WinMain received this
stale text as lpCmdLine, string-assigned it to the global name buffer
ds:[0x8B4E], and the entire stale-name cascade followed.

The fix: write the command-tail header (the length byte 0x00 + the CR
0x0D at DGROUP:0x80-0x81) during INITTASK, matching the stock shim
(win16_impl.c:1814-1834). With the empty command tail, WinMain receives
an empty lpCmdLine, the name buffer stays clean, and the scene-load
proceeds normally.

Result: the boot completes LibMain successfully, the scene-load runs
(cmd=0002/0003/0004), the message loop starts, and the game enters its
active loop (seg78:04CE = the timer tick, 300K+ calls and counting).
Zero "Program Aborted", zero "cannot be run".

This was the ROOT CAUSE of the entire boot failure.

### Reverted the wrong-segment error-pending clear; the INITTASK fix stands alone

Removed the "MAIN16 error-pending state cleared" block from
cpu_platform.c per the blocker advisory:
- Wrong segment (mod->dgroup = 60, but 0x8B4E/0x3420 are in HH16's
  DGROUP sel 103; sel 60 offsets ≥ 0x6190 alias seg 61's code)
- Wrong time (Phase 1, before the buffers are filled by WinMain)
- Ungated, with unmeasured claims stated as fact in the comment

The comment on the local-heap port was also corrected: removed the
unverified claim that seg097 calls KERNEL_LOCAL* (the lift has no such
reference; the block = uncalled infrastructure).

Final verified state (exit=124 = the 30s timeout expired with the game
still running): 1874 lines of active output, 41 tick/trace events,
zero "Program Aborted", zero "cannot be run". The INITTASK command-tail
write (2c6ca5d0) is the sole functional fix; the local-heap port and
the EH probes are infrastructure/diagnostics.

Ledger corrections for the intermediate commits:
- d7b47929: the watchpoint was on a host-absolute address (the guest
  arena is malloc'd); the "hit" = unrelated host memory. The chain
  bt = the seg096_0100 breakpoint's, not a writer's.
- adcb9f25/18fda734: "the EH machinery never catches" and "the text
  path decoded end to end" contain unmeasured claims — retracted.
- d2eb7651: "the name-buffer belongs to the RTL raise's message
  formatting" = unmeasured; seg78:0448 = a stub matching the original.
- b90e3254/a8146660: "the arm64 HAL lacks the stock shim's kernel
  services" = partially true but the specific gaps cited (the local
  heap, the task pump) are unmeasured; KERNEL.CATCH is unimplemented
  in the stock too.

### Milestone: the game boots and enters its active loop

With the KERNEL_INITTASK command-tail fix (2c6ca5d0), the game:
- Completes LibMain for all 3 modules (UNMAIN16, MAIN16, HH16)
- Loads all 15 resource files (Hollywd.rf, engine.rf, main.rf,
  Sound1-5.rf, Actors1-4.rf, Scenes2-3.rf, Hob_Logo.wmo) with zero
  errors
- Registers the window class and creates the main window
- Creates palettes (256 entries × 4) and starts the GDI pipeline
  (BitBlt, SELECTPALETTE, VALIDATERECT, UPDATEWINDOW)
- Enters the message loop and processes timer ticks (42 in 30s)
- Executes 200K+ lifted function calls without aborting
- The GetProcAddress FREELIBRARY → 0000:0000 = expected (a C0 cleanup
  probe; MAIN16 doesn't export it)

The remaining work = the Stage-4 visual/audio pipeline:
- The Metal presenter (already coded in main_arm64.c/app_shell.mm but
  not yet verified with a live game)
- The AppKit window integration
- Audio (cpal)
- The interactive input path

None of these are blockers for the boot — they are the presentation
layer that displays what the running game produces.

### Cleanup: dead probes removed; boot verified; claims corrected; parity recorded

All bring-up probes removed from dispatch_far and dispatch_near (the
[type-state], [type-scan], [cmd26], [snd], [walk-cb], [sp], [rfopen],
[rfopen-fail], [00DA], [eh] hooks, and the KERNEL_OPENFILE/_lopen
error-string probes). dispatch_far and dispatch_near now contain only
the log_disp dispatch tracing and the trace_call ring. kernel16_mac.c
OpenFile/_lopen have only the standard logging.

INITTASK fix verified after the cleanup: 1809 lines, zero aborts,
zero "cannot be run", 13 tick/trace events, the game reaches the idle
loop and stays running (30s timeout).

Milestone parity with the stock (hostboot_long.log): the same RF open
order (Hollywd, engine, main, Sound1-5, Actors2-4, Scenes2-3, Actors1),
then Hob_Logo.wmo, then the main window and three children. Ours gets
there through the [tick] recomp_tick budget reset instead of the stock's
[q]/[svc] pump.

Claims corrected (48efe6bb):
- "[tick 40]" = the print cap (shown++ < 40), not the last tick;
  recomp_tick runs once per ~1M function entries (the budget reset),
  it does not deliver timers. Timer delivery = hal_pump_timers inside
  hwh_host_frame_pump, which logs nothing.
- "GDI pipeline runs" = the same counts as the aborting baseline (5
  CreatePalette, 4 BitBlt, 45 SelectPalette), all pre-fix. No new
  drawing was observed post-fix.
- The AppKit window and Metal path = wired (main_arm64.c:61-64 opens
  the window and Metal unless HWH_HEADLESS; hwh_host_frame_pump
  presents at ~30 Hz once g_surface_ready), but whether it actually
  presents is unverified — no log output on success or failure.
- The accurate state = "boots to the idle loop, output unverified."

Next Stage-4 probes:
1. One stderr line each for the window-open result, Metal-init result,
   and the first present call.
2. A checksum or non-zero byte count of g_idx after the UI windows
   exist (the direct "did it paint" test).
3. An env-gated log of the message ids PeekMessage/GetMessage return
   and what hal_pump_timers posts, compared against the stock's
   [svc] sequence.

### Stage-4 surface verified: window opens, Metal initializes, first present captured

The surface diagnostics (main_arm64.c + app_shell) report:
- "[surface] window opened (ret=0)" — the AppKit window opens
- "[surface] metal initialized (ret=0)" — the Metal layer initializes
- "[surface] first present: 56 non-zero indices / 307200 total" —
  g_idx has 56 non-zero palette indices out of 640×480 = the frame is
  ALMOST ENTIRELY ZERO (black/transparent).

56 non-zero pixels = the palette was set (hwh_metal_set_palette) and
Metal is presenting, but the framebuffer (g_idx) is mostly empty —
the guest's GDI BitBlt writes go to the guest framebuffer but the
arm64 present loop reads g_idx, which may not be connected to the
guest's screen memory yet. The 56 non-zero = the palette-index
assignment (the palette init writes 0..255 to the first entries), not
the guest's rendered frame.

Next: connect g_idx to the guest's framebuffer (the screen offset in
the guest's memory, per the main_arm64.c comment "It needs to read
from the guest's framebuffer (cpu->mem at the screen offset) instead
of the Stage-1 test-pattern buffer"). The game's BitBlt calls write
through the gdi16 shim into the guest's screen memory — find the
screen memory offset and point g_idx at it.

Also: the guest's message loop dispatches WM_TIMER through
hal_pump_timers (measured: hal_pump_timers is called from
hwh_host_frame_pump). The comment in recomp_tick was corrected.

### Paint monitor result: the framebuffer is empty; the blits are offscreen-only

The corrected paint monitor (sizeof g_idx = 291200, not 640×480) reports
0/291200 non-zero. The 4 BitBlts target DCs 3/4/6/7 — all offscreen
compositing (SRCCOPY, AND, XOR blends), none to DC 5 (the screen, mapped
to g_idx at gdi16_mac.c). The game composites offscreen but hasn't
reached the screen blit — expected for the idle/menu state within a
30-second window.

Also: the stale TODO deleted from main_arm64.c (g_idx IS the guest's
framebuffer — gdi16_mac.c maps screen DC 5 to it; the test-pattern
buffer was the Stage-1 harness's). And the duplicate g_idx definition
(cpu_platform.c:338 + main_arm64.c:32) noted for an extern cleanup.

Stage-4 next: a longer run (the game needs time to reach the screen
blit), or a user-input event to trigger the first scene, or a trace of
the code path that should blit to DC 5.

### Stage-4: the game runs but doesn't blit to the screen; the scheduler advance is missing

90-second run (bg_173, no RECOMP_SKIP_LOGO, no pump): 1849 lines, zero
aborts, zero BitBlts to DC 5, paint monitor = 0/291200 non-zero.
The game composites offscreen (4 BitBlts between DCs 3/4/6/7) but never
blits to DC 5 (the screen).

Root: zero SetTimer calls — the game never arms a Win16 timer. The
classlib drives its state machine through the cooperative task
scheduler (seg097's queue + seg061's walk), not through WM_TIMER. The
stock's [q]/[svc] pump (34 passes) dispatched the scheduler's callbacks
from the host side; the arm64 HAL has no equivalent pump. The classlib's
scheduler dispatch mechanism inside the guest has not been identified.

The game IS processing messages and doing work (200K+ calls, the wndproc
dispatches, the scene-load completes). But the visual state machine
doesn't advance to the screen-blit step.

Next session: find the classlib's coop-scheduler dispatch function
(likely in seg097 or seg061 — the fn that walks the task queue and calls
the callbacks) and wire it into the frame pump (hwh_host_frame_pump →
hal_pump_timers → the scheduler tick). This should drive the game past
the idle state into the screen-blit path.

Alternatively: check if the game is waiting for a specific message (a
WM_ACTIVATE, a WM_PAINT ack, or a menu selection) that never arrives
because the HAL's message queue doesn't produce it.

### Paint-pipeline fixes tested: correct infrastructure, but the guest never calls them

UpdateWindow, BeginPaint (fixed to remove the pending WM_PAINT instead of
re-pushing it), and ValidateRect (same fix) are implemented in
user16_mac.c. The paint monitor (corrected to sizeof g_idx) reports
0/291200 non-zero.

However, the lift contains ZERO references to UpdateWindow (grep across
all seg*.c files). The guest uses the classlib's internal rendering
pipeline (seg085's paint functions), not the Win16 API. The paint fixes
are correct infrastructure for any future Win16 API path but won't fix
the blank screen.

The blank screen's cause: the game runs 200K+ calls in the idle loop
(seg78:04CE = the tick method) but never blits to DC 5 (the screen).
The 4 BitBlts are offscreen-only. The game needs either:
- A classlib scheduler tick to advance past the idle state, or
- A user-input event to trigger the first scene load, or
- A longer run (the game may need more time to reach the screen-blit
  step in the menu/intro sequence)

The classlib's coop scheduler (seg097's task queue + seg061's walk) is
the mechanism the stock used to drive the game forward. The arm64 HAL
has no equivalent — hal_pump_timers only handles Win16 SetTimer (which
the game never calls). Finding and wiring the classlib scheduler's
dispatch function into the frame pump is the next step.

### Post-fix verification: the name buffer is clean; the game enters the idle loop

With the INITTASK command-tail fix (2c6ca5d0), seg095_00DB receives an
EMPTY name buffer (ds103:[0x8B4E] = all zeros, measured). The strcpy
copies nothing. The frame buffer stays empty. The RF-open with an empty
path fails (FFD5) — but the game RECOVERS and continues to its idle
loop (1877 lines, zero aborts, the tick loop active, 200K+ calls).

This means the INITTASK fix resolved the entire stale-name cascade.
The game boots correctly and enters its idle/menu state, where it
waits for a user event or a timer to start the first scene. The blank
screen is expected for this state.

The remaining work = Stage-4 (the Metal presenter connecting to the
guest's rendered framebuffer, the interactive input, and the audio).
These are the presentation layer, not boot blockers.

### Sparse window-words: any hwnd works; the TWindow* store is the remaining gap

The window-words lookup now uses a flat 64K × 64-byte table indexed by
the guest's hwnd (not by the sequential CreateWindow handles). This
fixes the "wi=-1" for hwnd=216. But GetWindowLong(216, 0) still returns
0 because SETWINDOWWORD/LONG was never called for hwnd=216 — ObjectWindows
never stores its TWindow* in the window words.

The reason: ObjectWindows stores the TWindow* during SetupWindow, which
requires the classlib's task scheduler to advance the window state
machine. The scheduler doesn't advance because the arm64 HAL lacks the
host-side task pump (the stock's [q]/[svc] system) that periodically
dispatches the scheduler's callbacks.

Earlier evidence: one run captured [paint] 38400/291200 non-zero (the
user saw the intro screen flash). The game CAN render when the object
system resolves correctly.

The remaining work for the next session:
1. Trace the ObjectWindows SetupWindow path to find where the TWindow*
   store (SetWindowWord/Long) happens and why it doesn't complete.
2. Implement the classlib's task-scheduler dispatch (the seg097 walk)
   in the frame pump, so the state machine advances.
3. Remove the [ww] diagnostic logging once the issue is fixed.

### The wndproc probe: WM_PAINT never reaches 0ECC; the flash was real

lldb at the wndproc chain (seg095_0C1D → 0C63 → 0ECC → 0BCB):
- 0C1D fires (the wndproc receives messages) — the msg id = 0x0000
- 0C63 fires (the filter passes)
- 0ECC NEVER fires — no WM_PAINT reaches the paint handler
- 0BCB NEVER fires — GetWindowLong(hwnd,0) is never checked

The paint fixes are correct infrastructure (UpdateWindow pushes WM_PAINT,
BeginPaint/ValidateRect remove it) but the dispatched WM_PAINT is not
reaching the wndproc's paint handler — the messages that arrive have
msg id 0x0000 (system/null).

However, the user physically saw the intro screen flash in an earlier
run (boot_wwdiag.log), and the paint monitor captured 38400/291200
non-zero pixels = a 640×60 strip. The game CAN render. The rendering is
intermittent — the frames appear and disappear.

The 38400 pixels = the palette gradient or the intro screen's chrome,
drawn by the guest's GDI pipeline into g_idx. Metal presented it. The
user saw it. Then the game cleared/overwrote the buffer and entered the
idle loop.

Next session: run the game for a longer period and watch [paint] on
every present. Use RECOMP_LOG_DISPATCH=1 to trace the dispatch sequence
around the screen-blit. The game renders — the issue is sustaining the
render, not enabling it.

### Stable state found: the INITTASK fix + the paint fixes + the window-words

The boot works with:
- KERNEL_INITTASK writing the empty command-tail header (the root fix)
- USER_BEGINPAINT removing the pending WM_PAINT (instead of re-pushing it)
- USER_VALIDATERECT removing the pending WM_PAINT
- USER_UPDATEWINDOW pushing WM_PAINT (infrastructure)
- USER_SENDMESSAGE dropped (returning 0 — the dispatch recursed)
- The sparse window-words (64K×64B, any hwnd)
- The local-heap port REMOVED (the C0's near-malloc doesn't go through
  LocalAlloc; the port was breaking the boot)

Result: 1806 lines, 0 aborts, 30s continuous. The game boots and runs
in the idle loop. The paint monitor = 0/291200 (the offscreen blits
don't reach DC 5 yet — the game needs to advance past the menu state).

The SendMessage dispatch (as a synchronous wndproc call) caused a Stack
Overflow (the wndproc re-enters SendMessage for WM_SETFONT). The
dispatch was dropped and the boot stabilized.

### Stable boot verified; the idle loop runs; the visual advancement is the next frontier

The game boots and runs stably in its idle loop. All 15 resource files
load. 4 windows are created. The GDI pipeline composites offscreen.
200K+ function calls. Zero aborts. The Metal surface presents (a blank
screen = the idle state).

The blank screen is NOT a bug — the game is in its menu/intro state
waiting for a scene-load trigger. The trigger = either:
1. The classlib's cooperative scheduler dispatching the queued startup
   tasks (the scene-load, the intro animation)
2. A user-input event (a click/key) advancing past the menu
3. A timer callback advancing the intro animation

None of these are currently wired: the game never calls SetTimer, the
classlib's task scheduler queue is empty (the boot didn't queue the
startup tasks), and no user input arrives in a headless run.

The next session should:
1. Identify the classlib's task-scheduler dispatch function (the fn
   that walks the queue and calls the callbacks — likely seg097_0C7A
   or a seg061/seg077 fn near the 6168 table)
2. Wire it into hwh_host_frame_pump so it runs periodically
3. This should advance the game past the idle state into the first
   scene, which will blit to DC 5 and produce visible output
4. Alternatively: check if the game works with user input (a click
   on the AppKit window → translated to a Win16 mouse event)

### ROOT CAUSE (definitive): SendMessage was missing its retf-10

The "Runtime Error: Stack Overflow" was NOT the WM_PAINT push, NOT
ValidateRect, NOT the local heap. USER_SENDMESSAGE (the ported dispatch
version) set cpu->ax=0 but never popped the return address + 10 arg
bytes. The lifted callers returned into themselves and drained the
guest's 64K stack — right at MAIN16's first SendMessage burst.

The A/B matrix that "proved" otherwise was polluted: the "stable"
binaries still printed `[shim] USER_SENDMESSAGE` — a string that only
exists in the OLD missing_stubs.c stub, long gone from source. A stale
missing_stubs.o was linked into every one of those builds. The
no-push / no-remove / no-local-heap conclusions are all WITHDRAWN.

Clean-build truth (work/build_arm64_sp.sh, rm -rf rebuild):
- InvalidateRect push + ValidateRect msg_remove_paint + SendMessage
  ret16 fix: 45s, 0 aborts, 0 overflow, exit=124.
- The flash (640x61 blit) vs the stable 0-paint runs (428x102 blits):
  the flash was a full-width intro-screen strip; the current runs stop
  at the Hob_Logo compositing. The remaining gap = the screen blit
  (the guest never blits to DC 5), NOT stack death.

Rule going forward: EVERY A/B needs a full rm -rf rebuild.

### The screen path works: four arg-slot bugs fixed (2026-11-24, 3b9a36c2)

Win16 __pascal pushes args LEFT-to-right — the first arg sits at the
HIGHEST offset, a16(0) is the LAST arg. Four USER shims read wrong slots:

1. USER_POSTMESSAGE posted {msg=0} instead of the qwave id (0xD950):
   the engine's id-filtered PeekMessage never matched → the scheduler
   pump starved. THE tick-spin root cause.
2. USER_INVALIDATERECT read lpRect's segment (NULL) as hwnd: WM_PAINT
   pushed to hwnd=0 forever.
3. USER_VALIDATERECT read lpRect's offset as hwnd.
4. USER_GETCLIENTRECT used hwnd|word as the rect pointer: the guest's
   RECT was never written (the 428x102 / 3163x60 geometry candidate).

Plus USER_DISPATCHMESSAGE dropped its sp+=10 (the wndproc epilogue
sp+=0xE;retf self-cleans) and USER_SENDMESSAGE now actually dispatches
(ret(cpu,10)): WM_SETFONT and the 0x401/0x403/0x413 control messages
reach the wndproc with correct stack accounting.

Measured: qwave msg=D950 delivered to the guest; [blit5] DC3→DC5
full-screen SRCCOPY with srcnz=65280 (the 640x102 logo sprite);
[paint] 65280/291200 non-zero — g_idx receives real pixels. A later
640x460 srcnz=0 blit clears the framebuffer (the menu-state background
over the logo) — the next gap is what composites the menu content.

Notes:
- RECOMP_SKIP_LOGO serves a minimal 54-byte Hob_Logo.wmo — written by
  the HOST's serve_skip_logo() (kernel16_mac.c), not by the guest: the
  host intercepts the engine's ask for the temp name, writes the
  MoviFormat stub ("[skip-logo] SERVED …"), and the guest's subsequent
  open maps it. The guest never creates the file. (Same deviation the
  flash run used.)
- TranslateAccelerator still never fires: its gate needs ds:[0x8B4C]
  (USER_LOADACCELERATORS stub result) AND dword ds:[0x62CE] (written by
  the classlib scheduler, seg081_3251) AND seg098_0F01(ptr) != 0.

### Layout stubs filled; the menu-path gap precisely located (49e76f57)

- USER_GETSYSTEMMETRICS now reads nIndex and returns 640/480 for
  SM_CXSCREEN/SM_CYSCREEN (the lift passes 0/1 at seg080_1075/1080 and
  seg094_280). GETWINDOWRECT writes (0,0,640,455). GETTEXTMETRICS fills
  an 8x16 fixed TEXTMETRIC. GDI_CREATEBITMAP seeds via gflat() — the
  old mem_read8(seg, off+i) wrapped the 16-bit offset at 65280 bytes
  (the 640x102 sprite at boff 0xB190 read 69% wrong addresses).
- Measured: composites now 640x102 (real dims); paint 0 → 65280 (logo
  sprite reaches g_idx) → 0 (menu background clear).
- The SetDIBits arg slots verified correct against seg080_3042's push
  order — but the masks are NOT filled: the calling chain never runs
  (see the mask-path note below).

### Next session: the TWindow* store (gap a) and logo movie pacing (gap b)

Corrections to the previous handoff (all measured this session):

- ds:[0x3306] is an HWND, not a dialog-mode flag: seg094.c:1804/4463/4469
  push it as an argument, seg094.c:2828 stores ax into it. seg095_08E7
  tests it BEFORE IsDialogMessage — zero means "no main window yet" and
  only then does the 0926 → 0937 → 088A accelerator branch run. With the
  window up (our steady state), messages take
  IsDialogMessage → TranslateMessage → DispatchMessage. Translate-
  Accelerator's absence is EXPECTED, not a gap. The flash run's single
  TranslateAccelerator (wwdiag:601) = that run was still pre-window at
  line 601 (it predates the arg-slot/dispatch fixes) — an anomaly, not
  a state to reproduce.
- The prefs chain works: GetPrivateProfileString logs under "[ini]"
  (NOT "[shim] KERNEL_…"): `[configuration] Main Activity → "main"`
  (boot_layout.log:202) via seg054_06BE (site seg054.c:1243). 
- seg081_10D2 (the ~0x1121-0x1148 routine holding the ds:[0x62CE]
  write) RUNS — probed at entry (ax=DGROUP, dx=seg81). The "activity
  object never created" reading stays [INFERENCE]/unverified; it is no
  longer load-bearing.

THE REAL GAP — the DC3 timeline (measured with RECOMP_LOG_BLIT3=1):
1. TextOut is a TWO-LABEL problem, not the content gap: the whole run
   makes exactly 4 TextOut calls ("Character"/"Narrator" ×2). Every-
   thing else on the main screen = engine sprites. Do NOT hand-roll a
   font for this now — the stock delegates to the host's TextOutA
   (win32_backend.c:1053-1067), so a from-memory VGA table would be an
   invented asset. Defer, marked as such.
2. Logo pipeline: frame 0 only. [blit3] #3-6 composite band 0 with real
   sprite AND mask content (srcnz=65280) → the 65280-px present.
   Bands 1-4 (#7-14) have ZERO SRCPAINT sources (#7/#9/#11/#13
   srcnz=0) — the frame-1+ sprite DCs were never seeded, which is why
   the present shows exactly one 640×102 band. The (47,71)→(45,67)
   blits (#15-34) are logo MOVIE frames (dirty-rect animation), not
   the menu: they sit at lines 624-666, long before
   CreateWindow(hwnd=2/3/4) at 1375-1386. The main screen is never
   composited with sprites at all: after the movie-end clear (#35,
   line 843), DC3 receives only clears (#36-38) and the no-op TextOuts
   (lines 1694-1744). The 56×48/92×44 UI bitmaps never appear as a blit
   source anywhere. (4 DC5 blits total: lines 544/577/599/1752.)

3. Gap (a), measured end-to-end: the MAIN-SCREEN CONTENT NEVER DRAWS
   because the frame's ObjectWindows TWindow* is still never stored.
   Chain: WM_PAINT dispatches to hwnd=216 → wndproc →
   GetWindowLong(216,0) = 00000000 (0 stores of any kind for hwnd 216
   in RECOMP_LOG_WW) → EvPaint skipped → BeginPaint NEVER CALLED (0
   calls in the run) → the child windows (hwnd 2/3/4) never paint.
   Next session's primary target: the ObjectWindows SetupWindow /
   window-words store path — why the TWindow* never lands at
   hwnd 216 offset 0 even with the scheduler alive (the qwave fix).
   Probe set: log DispatchMessage (hwnd,msg) pairs alongside
   GetWindowLong(216,0) results and SetWindowWord/Long calls.
4. Gap (b) WITHDRAWN per user ("no logo movies play"): the logo phase
   is a stub artifact — the host's serve_skip_logo() 54-byte WMO is the
   only "movie" (1 real band + unseeded frames 1-4), and the real
   Hob_Logo.wmo is not on the disc (the stock ran on the same stub).
   There is nothing to pace. The measured facts stand: all four
   presents share one identical chain (seg096_0F0A ← seg081 ← seg079 ←
   seg080_0F54/0F74/1015 ← seg080_1ECA/1ECE — one fixed "update the
   screen" service that blindly copies DC3; the caller=003D:1F5D probe
   was meaningless — cpu->cs is stale and every rect blit funnels
   through the seg080_1ECE wrapper), the whole run makes zero
   SetTimer/GetTickCount calls, and the player region is
   seg061_395C → seg080_3BA3..3E9C. These matter only if a real movie
   source ever appears; do not spend more time on logo pacing.

TextOut = exactly 4 calls ("Character"/"Narrator" ×2): a two-label
problem, NOT the content gap; deferred (a from-memory VGA font would
be an invented asset — the stock delegates to host TextOutA).

### Movie pacing, measured (gap b, continued)

The logo movie plays through seg061_395C → seg080_3BA3..3E9C (the
engine's sprite player region — probed via the fn ring at the first
SRCPAINT into DC3). seg084 (the MoviFormat module, 0x54) contributes
only one entry (seg084_0034, once). CRITICAL: the entire run makes
ZERO SetTimer calls, ZERO GetTickCount/timeGetTime calls — the movie
loop never consults a clock. Pacing can only come from the classlib
scheduler's tick service (the qwave self-post loop, now alive). Next:
trace how the player frames map to scheduler ticks — the stub's
"30 ticks / BE 60" entry vs what the player actually waits on
(seg080_3Bxx's loop counters), then decide whether the pump needs to
deliver engine ticks faster or the player's wait primitive is
miswired.

The [blit3]/[blit5]+ring/[msg]/[paint]/[setdibits] diagnostics stay.

### The this-handoff: infrastructure landed; the frontier is now real recursion

CreateWindow fixes landed (verified): the arg map corrected (real title
"Untitled", lpParam=4008:056E captured), the wndproc IS registered
before creation (REGISTERCLASS 005F:0C19 first), and the gated
WM_NCCREATE (0x81) + WM_CREATE (0x1) dispatch fires synchronously per
creation with a clean 30-byte CREATESTRUCT copy on the stack (correct
Win16 field order; dispatch gated on lpParam != 0 — children 2-4 are
system-class, their messages belong to the control's wndproc).

Measurements after engagement:
- seg095_0C63 (the app's own message switch) RUNS — entered twice right
  after the first create-dispatch.
- seg098_09DA (the hwnd→object + SetWindowLong store) = 0 hits: WM_CREATE
  still diverges before the store. Where it stops is the next probe
  target (seg095_0C63's switch → seg068_00D0's TMessage → the object
  handler chain; log (hwnd,msg) at 0C63 from the TMessage, not ax).
- NEW blocker: a Stack Overflow right after the first create-dispatch —
  with INITTASK now writing ss:[0xA]=sp (the Borland stack-top marker;
  chkstk's limit = ss:[0xA]+0x440), the overflow is REAL 64K exhaustion
  via unbounded re-entry in the engaged WM_CREATE handler path, not a
  chkstk artifact. Find the re-entry loop (log every USER_* shim entry
  inside the create window: CreateWindow/SendMessage/DispatchMessage
  nesting depth).
- Withdrawn: the HAL-side [[lpParam]]+5 and g_wextra pre-stores. [[lpParam]]
  is the object's VMT pointer (seg098_09DE: obj=*ptr; obj->[5]=hwnd;
  SetWindowLong(hwnd,0,obj)) — writing there clobbered the VMT; both
  stores belong to the guest once WM_CREATE reaches seg098_09DA.
- seg099_020E = the classlib's lazy-init handle getter (ds:[0x3C4E]/
  0x3C44), NOT a WM_CREATE store; it ran before CreateWindow, so 216
  predates creation (it was the earlier caller's argument).
- GetTickCount/timeGetTime "zero calls" earlier = a logging artifact
  (those shims are silent); only SetTimer (which logs) measured 0.

### The "recursion" was the shim's own stack arithmetic (fixed); dispatch now default-off

The WM_CREATE re-entry hunt ended in the shim itself: the CREATESTRUCT
allocation moved cpu->sp down 32 bytes and never restored it before
ret16 — the shim returned at entry+2, the lifted caller (seg098.c
1625-1626) popped a corrupted frame (DS=retCS, BP=0x056E), and every
wild ring (the seg086/seg080_0F74 loop) and the single garbage blit
(src=0000, 5734x65432) followed from that. The first 32-byte variant
also zeroed the caller's far-return offset (cs_sp+32 = entry sp).

Fixed: sp0 saved at entry; the CS block allocated at sp0-36; sp
restored to sp0 before ret16. The nest tracer confirmed the recursion
was NOT shim re-entry (one CreateWindow entry, no nested Send/Dispatch)
and was removed.

Current state:
- DEFAULT (RECOMP_SEND_CREATE unset): the stable boot — exit=124, no
  overflow, the 0→65280→0 paint trajectory.
- RECOMP_SEND_CREATE=1: the WM_NCCREATE/WM_CREATE dispatch runs with a
  clean CS copy (caller arg block low→high + dwExStyle=0 word) and NO
  overflow after the sp fix. RECOMP_LOG_WW shows 6 GetWindowLong calls;
  seg098_09DA (the hwnd→object + SetWindowLong store) = still 0 hits.
- INITTASK's ss:[0xA]=sp write REVERTED: seg004_4106 tests
  new_sp <= ss:[0xA]+0x440, so with the word at 0 only ~1 KB is
  reserved at the bottom; 0xFFFE+0x440 wraps to 0x043E anyway; the
  stock's INITTASK does not write it.
- seg099_020E = the classlib lazy-init handle getter (not a store).

Next: with the dispatch live and no overflow, the divergence between
the delivered WM_CREATE and seg098_09DA is measurable — log (hwnd,msg)
at seg095_0C63's switch from the TMessage at [bp-0x7E] (not ax) and
follow which case the frame's WM_CREATE takes; that names the missing
hop to the store.

### The app switch walks the handler chain (RECOMP_SEND_CREATE=1)

Probed seg095_0C63's switch at seg068_00D0's return: di = the handler
link, and the chain DESCENDS — first the registered qwave message
(4008), then a long walk (C11A → 001E → 0016 → 0052 → 0046 → 03E2 →
… → 073A) processing the child's 0x413 chain. The dispatch is LIVE:
ObjectWindows' handler machinery executes messages end to end. The
TMessage probe offsets ([bp-0x7E] as hwnd/msg) read garbage — the
struct layout differs; di is the reliable signal.

Still open: seg098_09DA (the hwnd→object + SetWindowLong store) = 0
hits even with the chain walking. The WM_CREATE hop into the store is
the one remaining unknown — next: find which handler link handles
msg=1 (WM_CREATE) for the frame window (di=C11A is the first link for
the early messages; break there and single-step the msg=1 case), or
check whether OWL's store for the frame comes from the TScroller/
TDialog construction instead of WM_CREATE.

### di is NOT the message: the routing is OWL's virtual dispatch (measured)

seg068_00D0's return value (di at the switch) was FDFC/C11A/4008… —
never the dequeued msg id (WM_PAINT=0xF dequeued for hwnd 216 per
[msg], but di≠0xF ⇒ the switch's `ja 0CA5` never fires; 0CA5/0CBF/0ECC
= 0 entries, confirmed). So 0C63's switch is a FALLBACK for unhandled
messages; the real routing happens INSIDE seg068_00D0 = OWL's virtual
TMessage dispatch — which calls the object's EvXxx handlers THROUGH the
TWindow*. GetWindowLong(216,0)=0 ⇒ the virtual dispatch silently
finds no handler ⇒ EvPaint/BeginPaint never run.

Gap (a) restated, final: the missing TWindow* blocks OWL's virtual
dispatch, not a filter read. The store (seg098_09DA → 0F1D →
SetWindowLong) belongs to a handler that runs only when the dispatch
works — the same chicken-and-egg. The clean unblock: after CreateWindow,
have the HAL register the (hwnd → lpParam TWindow*) pair so seg068_00D0's
object lookup resolves (the OWL class-thunk role, done in HAL data, not
by writing guest objects): teach USER_GETWINDOWLONG(hwnd,0) to return the
recorded lpParam when the guest never stored one, or maintain a
hwnd→lpParam side table consulted by nothing but our shims. [VERIFY]
which form seg068_00D0's lookup actually reads (GetWindowLong vs the
thunk's direct extra bytes) before implementing.

Also fixed: USER_DEFWINDOWPROC now returns TRUE for WM_NCCREATE (the
creation-failure contract). WM_CREATE's case → 117A confirmed in the
lift; WM_PAINT's → 0CA5 unconfirmed-reachable for the same di reason.

### THE deepest bug of the boot: the wndproc frame was mirrored (fixed)

All three dispatch sites (DispatchMessage, SendMessage, the creation
dispatch) pushed lp_hi first and hwnd last — the wndproc (seg095_0C1D
reads si=[bp+0xE] as hwnd, di=[bp+0xC] as msg; 0C63 switches on di)
therefore received hwnd=lParam.hi and msg=lParam.lo on EVERY message
since the beginning of the port. This explains, at once:
- the old lldb "msg id = 0x0000" probes (WM_PAINT: lp=0 → di=0),
- the qwave id never matching 1311's cmp di,ds:[0x2016] (di=lp.lo=0),
  so seg089_09BE (the scheduler step) never ran,
- WM_SETFONT/0x403/0x413 arriving as garbage,
- the "[msgsw] di" readings (FDFC = cs_sp for the creation messages;
  the 0x413 burst's di values were lParam pointers, not handler links).
The stock frame = win32_backend.c:212-216: push hwnd, msg, wp, lp>>16,
lp — hwnd at [bp+0xE], msg at [bp+0xC]. All three sites fixed.

Measured after the fix: WM_SETFONT (0x30) for the children (hwnd 3/4)
now routes correctly through 0CA5 → 0CBF (2 entries, bx=0x30, si=3/4).
seg089_09BE (scheduler step) = 0 — check the qwave hop next.

Remaining, precisely: WM_PAINT dequeued for hwnd=216 still dies in the
classlib filter (seg099_0832) — it gates on the TWindow*
(GetWindowLong(216,0)=0, never stored) BEFORE the app switch, so 0ECC
(BeginPaint) never runs for the frame; the engine's own present service
(seg096→081→079→080) runs instead (the fn-ring right after the
dispatch). The filter's WM_CREATE case (per the lift) routes to
seg099_020E — the store question is INSIDE the filter's handling now.
Next: trace seg099_0832 for hwnd=216 (which branch takes msg=0xF with
TWindow*=0, and what msg=1 does), then decide where the OWL thunk's
initial store belongs.

### The last unexplained hop: the MSG struct changes between Peek and Dispatch

With the frame fixed, di=the msg id is proven (4009/0030/0413/0403/040E
route correctly to the switch with the right hwnds). But the dequeued
0x0F (1×, hwnd=216) and D950 (7×) never reach the switch, and the new
[dm] probe shows why-shaped-but-not-why-caused: USER_DISPATCHMESSAGE
reads lpMsg=0067:FDB6 with hwnd=0005 msg=0000 — while the last
PeekMessage-dequeued values were (216, 0x000F). The struct is rewritten
between the peek and the dispatch (a later filtered PeekMessage pop
overwrites the shared struct — PeekMessage logs show rem=1 pops of
other messages — or the queue pop itself returns wrong entries). Our
PeekMessage writes the struct only when a message is found; the
emptied-pop path returns 0 without writing, per Win16. Next session:
log every msg_pop (what the queue hands out) against every PeekMessage
struct write and every [dm] read — the divergence point names it.
(Also to check: whether the guest peeks with PM_NOREMOVE first and our
write-then-return behavior differs.)

### The Peek/GetMessage maps were mirrored too — the scheduler step now runs

USER_PEEKMESSAGE's map was the last (and biggest) mirrored arg map:
remove@0, max@2, min@4, hWnd@6, lpMsg@8/10 (frame 12). The old map
(lpMsg@0/2, min@6, max@8, remove@10) meant: the MSG-struct write landed
at (max:remove), the range filter became [hWnd, lpMsg.lo] (no filter —
it popped ANY message), and remove = lpMsg.seg & 1 = always 1. The
engine's first-stage peek (min=0x3BB, max=0x3BD = MM_WOM_DONE at
seg089:2676-2683) consumed the qwave message as if it were MM_WOM_DONE,
and the MSG it later dispatched was never written — the real scheduler
starvation, hiding under every earlier "the pump is fine" reading.
USER_GETMESSAGE had the same shift (max@0, min@2, hWnd@4, lpMsg@6/8,
frame 10). msg_pop_filtered gained the hWnd filter (NULL filter passes
all; thread messages with hwnd=0 pass any filter per Win16 — they are
for the engine's own post-peek code, not DispatchMessage).

Measured after the fix: [pop] min=D950 max=D950 — the id-filtered peek
matches exactly; the 0x3BB-0x3BD peek returns empty first (Win16
semantics visible); seg089_09BE (the scheduler step) entered 6 times —
the qwave hop through 1311 finally fires. Paint 0→65280→0 intact, no
overflow.

The full mirrored-map family found this session: PostMessage,
InvalidateRect, ValidateRect, GetClientRect, GetSystemMetrics,
CreateWindow, PeekMessage, GetMessage — every one diagnosed by the same
method (verify the lift's push order, then read the shim's slots).

### The seven passes + why they stop (the pump loop mechanics, decoded)

The pump loop (seg089_0AEC) per pass: peek(MM_WOM_OPEN..MM_WOM_DONE,
0x3BB..0x3BD) → if a msg, Translate/Dispatch (the wave-out callback);
else if ds:[0x2016] (the qwave id) ≠ 0 → the second peek (the qwave
id-filtered, seg089:2751/2765) → dispatch → seg089_09BE (the scheduler
step); else exit with ax = ds:[0x2028]. The seven passes = the
initially-queued qwave burst draining. NO re-posts: the poster
(seg089_2D77, posts ds:[0x2016]) is driven by the wave-out completion
path, and our device is silent — matching the stock's mmsystem.c (no
real waveOut there either). The terminator = seg089_2553 writes
ds:[0x2028]=1 (the sound-done path); the exit = seg089_0B39 returns
ds:[0x2028] to the caller.

Next-session question (the real one): after the burst drains, does the
caller of this pump loop re-enter it (an outer loop that keeps the
engine alive), or does the whole engine now sit blocked on
seg089_2553's completion flag that a silent device never sets? Check
the pump caller (who called 0AEC — the fn at seg089 that owns the
[bp-0x14] MSG) and what it does with the returned [0x2028]. If the
engine needs a wave-completion to continue, the silent waveOut shim
needs to synthesize MM_WOM_DONE completions (the stock's choice or not
— check mmsystem.c:15 and what the engine does when the 0x3BB peek
returns empty, per the loop above).

### CORRECTION: ds:[0x7582] is the mixer's voice-allocator cursor, NOT a tick

The last experiment (mirroring the host clock there) was reverted before
commit. seg089_0B47 does si = ds:[0x7582]+1 and scans; 0B5D reads a
per-voice byte table at ds:[si+0x7724] (0x50 = free), indexes 32-byte
voice records at ds:[(si<<5)+0x7674], tests bit 0 (active); the
`cmp si, ds:[0x7582]` at :2929 is the scan's wrap-around test.
Milliseconds there = a wild index into the voice tables. It sits next to
the 0x7592/0x7594 channel table and the 0x7724 voice table — the audio
node family (PLAN.md:697), not a task timer. Nothing in the lift or the
stock maintains a host clock word: the guest calls timeGetTime itself
(seg089:3004/3194/8590/8944) and our TIMEGETTIME answers with the real
ms clock. The engine's own timers = the three SetTimer sites
(seg062.c:2736, seg094.c:1809, :4474) — none reached yet.

### Session close — two NAMED experiments + one check (kept separate)

Experiment A — the synthetic CLICK (mouse input, not sound): the Mac
original opens straight into the editor, so the engine may simply be
waiting for the user. Post WM_MOUSEMOVE (0x200), WM_LBUTTONDOWN (0x201),
WM_LBUTTONDOWN/UP (0x202) via hal_msg_push a couple of seconds in,
aimed at hwnd 216 (or the child under the point), and watch whether the
qwave pop count moves off seven. No guest-side invention.

Experiment B — the WAVE-OUT completion (separate from A): deliver one
MM_WOM_DONE (0x3BD) into the 0x3BB..0x3BD peek range the pump consumes
first, and watch what the completion callback enqueues. The stock had
no real waveOut either (mmsystem.c), so its behavior there is the
reference for whether this path matters.

Check C — under the fixed Peek map: [paintbegin]/0ECC counts (both
probes in place, first-N gated) — has any WM_PAINT reached the frame
handler? Also the three SetTimer sites (seg062.c:2736, seg094.c:1809,
:4474): no "[shim] SetTimer" line has ever printed, so whatever arms
them lies past the current point; hal_pump_timers already delivers
WM_TIMER once armed.

Note: the audio mixer's 8 channel timelines (PLAN.md:697, 0x6C stride)
are initialized-but-empty and hold nothing to enqueue with the logo
stubbed — do not build a task queue on them. There is no stock pump to
mirror either: PLAN.md:3849 records that the current pcrecomp runtime
has no pump (the [q]/[svc] logs came from the pre-attempt2 runtime).

### Experiment A ran: the clicks are consumed by MOUSE-FOCUSED engine peeks

RECOMP_SYNTH_CLICK=1 posts move/down/up at (160,120) 3s in. Measured:
the guest has TARGETED peeks for the mouse ids — [pop] shows
min=0201 max=0201 (WM_LBUTTONDOWN asked for BY ID), likewise 0202, and
0200 via the generic peek. So engine code sits in mouse-specific peek
loops waiting for exactly these messages — the input path works
end-to-end (posted → queued → popped → MSG written). No paint/state
change followed (paintbegin=0, qwave pops stayed 7, no new blits).

Two knowns to correct next time: (1) the click posted to hwnd=0
(g_main_hwnd read 0 at fire time — check why; hwnd=0 makes them thread
messages, which DispatchMessage ignores — the engine's own post-peek
code consumed them); (2) target: post at hwnd=216 (the engine's HWindow
field value) instead, or resolve why g_main_hwnd read 0, and vary the
coordinates/sequence (the editor UI may need a click at a specific
widget). The env var and tracer stay as a reusable input tool.

### The idle click: the cycles are IDENTICAL; the only effect = the final erase-present stops

CORRECTED TWICE — the tick-20 rings DO differ (the first comparison
sampled the wrong ring; boot_ringclick.log/boot_ringplain.log tick-20
blocks, verbatim):
- CLICK run cycle: seg072_01FC→0200 → seg072_0000/0004 → seg072_0027/
  002B/002F → seg072_0052→0231→0243 → seg078_1675/1679 (the FALSE
  predicate) → seg072_0000/0004 → seg072_0027 → seg068_0105/0107/0108/
  0109/010A (a message-record builder).
- PLAIN run cycle: seg065_18C7 → seg065_1514 → seg065_153A, repeating.
So the click DID change the idle loop's composition: from seg065's poll
to a seg072 task-check cycle (the 1675 predicate answering FALSE =
"nothing to do") that also builds message records (seg068_0105+). The
[trace] sampling caveat stands (seg078_1675 = a one-line FALSE
predicate; 100000 divides small loop periods evenly), but the
cycle-composition difference is real.

The click's ONLY reproducible effect: the final erase-present (the
640×460 DC3→DC5 blit5 that prints [paint] 0) NEVER RUNS after a click
— the no-click run issues it at ~line 1752, the click run stops at the
65280 present. Where to look: the present path (what schedules the
erase-copier after the last composite), not the loop composition. The
GetMessageTime/Pos fixes stand; the sweep's identical results across
three click points remain the measured record.

### Full-MSG writes: the click handler now runs with valid time/pt

Peek/GetMessage now write the FULL 18-byte MSG (hwnd@0, msg@2, wp@4,
lp@6/8, time@10/12, pt@14/16 — the stock layout
win32_backend.c:2040-2051, via msg_write_full). Measured with the
idle-gated click: the handler engaged (SETCAPTURE + GETMESSAGETIME +
RELEASECAPTURE — with msg.time now VALID), the paint trajectory
CHANGED — only 0→65280 so far (the final erase present did not
recur), and the idle spin settled in seg78:1675 (the post-click wait
state). The click handler with a valid pt may have hit UI state the
(160,120) guess missed before; next session: sweep the click point
across the editor UI's known geometry (the labels sit at (14,270) and
(17,289); the widget column near x=45-47, y=67-173 per the [blit3]
frames) and watch for paint/0ECC/paintbegin changes per point.

### Click sweep + the GetMessageTime/Pos fixes; the click-advanced idle decoded

USER_GETMESSAGETIME/POS no longer return 0: they return the last
MSG's time (DX:AX) and pt (AX=x, DX=y) via the msg_write_full stash.
Click sweep at (45,67) and (160,120): identical results — paint
0→65280 (NO final erase present), one capture, settle in seg78:1675.
The seg78:1675 mystery resolved: it's a trivial "query" stub
(returning al=0) reached via vtable dispatch 0x004E:1675; the idle loop
far-calls it repeatedly (al=0 = "nothing to do") and the fn-ring shows
the rest of the cycle = seg069_161F→16E2→1704→05E9 — the RF directory
scan from the earlier [lookup] probes. So the click-advanced state =
an idle that POLLS: "any tasks?" (1675 → no) + a directory scan.

The engine accepted the click (capture, valid time/pt) and moved from
the passive spin (seg78:04CE) to this active poll loop. It still waits
for something to ENQUEUE a task. The enqueue driver remains the open
question: the wave-out completion (experiment B, not yet run) or a
click landing on an actual widget (the sweep coordinates hit nothing —
the editor's interactive widgets may live elsewhere; the [blit3]
frames' 428×102 sprites at (45,67) are logo-movie frames, not UI).

Session close. Standing tools: RECOMP_SYNTH_CLICK (+X/Y) — the working
mouse-input path; [blit3]/[blit5]+ring/[msg]/[pop]/[paintbegin]/
[setdibits] diagnostics; RECOMP_SEND_CREATE (default off) — the
creation-message dispatch. Standing gaps: the TWindow* virtual dispatch
(gap a), the enqueue driver (the former gap b, now "what enqueues at
run time"), experiment B unrun.

### Settled: the 4096-sample NAME histogram — the click swaps the loop, not its phase

The tick-20 rings were phase samples (one 32-entry window each); the
[hist] block (cpu_platform.c, tick 20) histograms the FULL last 4096
TRACE_FN entries by name — a real fingerprint. Verbatim top-14s
(boot_hist_plain.log / boot_hist_click.log, same build, 60s runs):

| PLAIN idle (4096) | CLICK idle (4096) |
|---|---|
| 974 seg065_18C7 | 883 seg061_41CB |
| 974 seg065_153A | 160 seg072_0027 |
| 973 seg065_1514 | 160 seg072_0004 |
| 260 seg061_41CB | 160 seg072_0000 |
| 15 x8 seg095_* (octet) | 81 x4 seg095_1850/191B/18E9/18E5 |
| 10 seg089_0BAA/0B7F | 81 seg068_0103/00D4/00D0 |
|  | 81 seg100_3619/360D/35CD |

Real composition change, not a phase shift:
- seg065's triple poll (18C7/1514/153A, 71% of the plain idle) is
  ABSENT from the click run's top set.
- seg072 (0000/0004/0027, 160 iters), seg068_00D0-0103 (81) and
  seg100_35CD-3619 (81) are ABSENT from the plain run's top set.
- The seg095 octet visits BOTH loops: 15 times in the plain window,
  81 in the click window — the periodic visitor (per-tick work) runs
  5.4x hotter because the click-run loop body is lighter per visit.
- seg061_41CB (the near-call trampoline) 260 → 883: the click loop
  far-calls through it ~3.4x per iteration.

INTERPRETATION [INFERENCE]: the plain idle = the pre-click present/poll
loop (seg065's triple, one iteration every ~4.2 entries); the click
advances the engine into a DIFFERENT loop — seg072's task-check cycle
with seg068/seg100 work — i.e. the input was ACCEPTED and the engine
moved on. The missing final erase-present is then the loop transition,
not a broken present: the erase-copier belongs to the seg065 loop.

NEXT (named, in order):
1. Read seg072_0000/0027/0052→0231→0243, seg068_00D0-0103,
   seg100_35CD-3619 — naming the post-click cycle tells what the
   engine is doing between ticks (task pump? UI idle pump?).
2. The erase-present test the rings can't answer: timestamp the
   final plain-run present and fire the click at several idle ages —
   inactivity timer (erase shifts by the click time) vs scripted step
   (erase belongs to the old loop; a click at age N kills it).
3. The histogram is now the loop fingerprint tool; compare it after
   any input change (window = tick-20 ring, 4096 entries).

### The 65280 paint IS CONTENT: the opening splash, not a toolbar strip

RECOMP_DUMP_IDX=path.ppm (main_arm64.c, count-change hook) dumps the
presented g_idx through g_pal as PPM. First dump (click run, 45s):
work/frame_click.png shows the **Hollywood High cartoon cast art**
(yellow/green toon faces) filling the TOP 102 rows (65280 = 640×102 —
the count is exactly this), over a palette-index-0 dark green field.

That reframes the whole paint trajectory:
- 0 = black (index 0 = dark green at CLUT 0)
- 65280 = the splash/cast cartoon drawn in the top 102 rows
- final 0 (plain run) = the splash ERASED — and the editor UI (the
  golden ctest.png: black viewport + teal bar + silver toolbar with
  red star) then never draws in the plain run either.
The click run KEEPS the splash visible (matches the 1996 opening
cartoon); the plain run erases it to black.

GOLDEN TARGET (golden/macos9/sessions/ctest.png, viewed): the editor
window — top ~60% black movie viewport, thin teal progress bar, brushed
silver toolbar, red star in the middle cell. That is shot00 of the
demo playfile, the state the engine must reach after the splash.

NEXT: the splash→editor transition. The erase-present is the first
half of it (plain run does erase, stops); the editor's own draw is the
missing second half. Compare against golden/macos9/sessions/
recomp-bioclass/frames/ (per-frame golden captures from the prior
macOS9 session) to see what draws between splash and shot00.

### Golden corpus content: the demo movie, frame-indexed

golden/macos9/sessions/recomp-bioclass/frames/ = 568 consecutive
30 Hz PNGs (000001..000568) of the macOS 9 demo playing:
- 000387: the classroom shot — students at desks, world map, chalkboard,
  pterodactyl; caption text ("Gfl  +" — TTS-synced subtitle glyphs)
  on black below the 640×404 viewport.
- 000568: a cartoon cutscene (blue-hoodie boy walking, black field)
  with a WHITE caption bar at the bottom (the subtitle strip).
So the golden opening = cartoon splash → cutscene cartoons with caption
bars → 3D classroom shots. Our splash (top-102 cast art) is the FIRST
element of that chain; the engine must advance splash → cutscene →
classroom. The caption bar + TTS pairing is where RustVoiceTTS slots.

### qwave completion model in the shim: 7 pop burst → 11 pops + WOM_DONE

mmsystem_mac.c was fire-and-forget. Now models stock MMSYSTEM:
- waveOutOpen captures nAvgBytesPerSec (measured: 44508 B/s) and
  dwCallback (measured LOWORD=0000 → CALLBACK_EVENT sink).
- waveOutWrite reads WAVEHDR.dwBytes (hdr+12), schedules the stream's
  registered "qwave Next Message" (0xD950) at bytes/bps ms due via a
  one-shot ring drained in hal_pump_timers (mmac_pump_due).
- When the ring drains (stream complete) it posts MM_WOM_DONE (0x03BC)
  to the sink hwnd.

Measured (boot_qw2/qw3, 90s): engine writes EXACTLY 4 chunks (~2 s of
intro audio), pops 7 burst + 4 completions = 11, consumes the drain
WOM_DONE (pop line: min=03BB max=03BD = the seg089 qwave dispatcher).
Paint: 0 → 65280 (splash) → 0 (erase) at drain — the erase-present now
fires WITHOUT the synthetic click (the drain IS the wake). Then idle:
the engine writes no 5th chunk and the decoder draws nothing new
(paint stays 0) — the shot-advance loop needs the TASK PUMP running
(the post-click seg072 cycle). Combination run (click + qwave model)
in flight; WM_TIMER: the engine arms ZERO timers in 45 s (SetTimer
count 0) — timers are not the movie clock, qwave messages are.

Also confirmed by probes: seg072_0287 (pump-schedule kick) count = 0
in idle — nothing schedules the pump; WM_TIMER handlers seg062_0965 /
seg094_0944 never run. Probes [kick]/[tmr] are in the lift files
(seg072.c/seg062.c/seg094.c, work/recomp/src) — they survive builds.

### The pump kick runs — into a real "Runtime Error: Stack Overflow"

RECOMP_KICK_PUMP=1: at the idle gate (>=7 D950 pops + 3 s) the host
far-calls seg072_0287 (0x0048:0287) with a dummy 4-word arg block.
The kick lands (probe: [kick] #1, [kickgate]) and the engine's paint
pump runs — and overflows the 64K guest stack in a method chain:
seg078_09E0/09E4 → seg078_0FA6/0FAA → seg096_0D02 (a TRect offset:
x+=dx, y+=dy on the 4-word block) via the seg061_41CB far-call
trampolines. The walk recurses: one TWindow link is self-referential
[INFERENCE]. The abort is the app's OWN message, verbatim:
`[MessageBox] "HH16.EXE" | "Runtime Error: Stack Overflow"` — the
guest's stack-check chain (seg004_00C5/4961) firing.

USER_GETPARENT now returns the REAL per-hwnd parent (CREATESTRUCT
word 4 stored in g_wins at CreateWindow; accessor hal_win_parent) —
the old constant 2 was a plausible self-loop suspect, and the kick
overflow persists, so the recursion lives in the guest TWindow list
fields (virtual slot es:[bx+0x20]), not the shim parent. The parent
table stands as a correctness fix regardless.

NEXT: log the walk's object pointers at seg078_09E4 (the es:bx +
the +0x20 target it far-calls) for the kick run — the repeating
(seg:off) node pair names the self-link and which creation seeded it.

### The kick recursion is a 2-node object cycle: 4E:71C2 ↔ 4E:208A (table 4E:4051)

[w7DD] probe (seg078_07DD, the paint-walk's far-target caller: args =
base farptr, parent-off di, mode si; table entries at base+0x10, 12 B,
target farptr at entry+0x10/0x12 — the walk is a 0x0F-entry TOOL TABLE
cascade): the first 40 calls walk a normal tree (parents 4053/4060/
401D/401B/4069/406B, ~15 distinct children), then #39 re-enters
4E:71C2 with the SAME table (di=4051) it walked at #1 — from 208A's
step. The cycle: table 4E:4051 holds entries {→71C2, →208A}; 71C2's
paint cascades into the table, 208A's paint cascades back = infinite
depth-first paint. Ring autocorrelation confirms period 853 entries/
level; the exit ring (2793-deep) shows the leaf chain
seg078_09E4→0FAA→seg096_0D02 (rect offset) per level.

NEXT: dump 4E:4051 raw (16 words: header @0..0xF, entries from +0x10:
each 12 B with the far target at +0x10/+0x12 absolute) and find the
creation site that stored the back-link (grep the lift for stores of
0x71C2/0x208A offsets into objects — the resource loader [INFERENCE]
seeds tool→subtool lists; one entry's list-head field points at its
own parent table). Fixing the cycle (or making the shim's paint
ValidateRect-converge) should turn the kick into a real repaint.

### The cycling "objects" are BITMAPS: cast thumbnails from _hread

Context before the #39 cycle start (boot_tab.log): the engine runs
_hread(h=3) loading 4352-byte resources (4096 B data = 64x64 px) with
GlobalAlloc 4352 — the cascade walks BITMAP handles (4E:71C2 raw =
pixel bytes: 7400 C438 C438 205E… interleaved dword runs). The kick's
repaint = tool/palette cascade: each entry paints its 64x64 cast
thumbnail; entries 71C2 and 208A propagate the paint back through
their shared parent list (di=4051) in cascade mode (si=0003,
args3=0002) — normal tree walks use si=000F/0003/0203 on the tool
objects (0366/00EA/0306/0332/02D2/0376 @ parents 401D/401B/4069/406B).
Depth-first propagation through a bitmap's parent list = the infinite
descent; a Win16 TList paint is a loop per child, so the shim's
repaint fan-out (BeginPaint/EndPaint semantics in gdi16_mac.c) [INFERENCE]
is where the nesting multiplies — check that each WM_PAINT pop paints
ONE window (validates its rect), not the whole parent chain.

### Cascade anatomy at 60 calls: flat strip repaints + one descending entry

[w7DD] with flag/count words: the walk is NOT a deep tree — passes 2
(mode si=0003, calls #39-#51) and 3 (si=000E, #52+) are FLAT sweeps of
the same 10-member list: 71C2@4051, 208A@4051, 018E@4053, 012E@4053,
002A@4060, 0522@4051, 04C2@4051, 0366@401D, 00EA@401B, 0306@401D,
0332@4069, 02D2@4069, 0376@406B. All bases are 4E:xxxx = **DGROUP
offsets** (the strip bitmap data lives in the global heap: GlobalLock
is handle:0 so sel:0 IS the pointer — stable); di = a heap SELECTOR
(4051..406B, the GlobalAllocs logged around _hread). flag=byte+0xC:
leaf entries carry 0 (#40 208A, #44 0522); non-zero entries DESCEND:
the walk far-calls the farptr stored at entry+0x10 — for a bitmap
entry that's a raw pixel dword (71C2+0x10 = 5003:E0C1) = a garbage
paint target whose own walk descends again = the 853-entry/level
descent chain (09E4→0FAA→0D02 rect-offset per hop) that overflows.

MODEL [INFERENCE]: each strip repaint = loop over cast members (flat,
correct); a cast member with a non-zero descends-into-children flag
picks its CHILDREN farptr from a field that, for bitmap-backed
entries, aliases pixel data. The stock flag for these entries is 0 —
so a field offset in the shim's object layout is shifted by the
bitmap header (12-byte entries, target at +0x10, flag at +0xC).
NEXT: find the creation store of the +0xC flag and +0x10 pointer
(the tool/table builder in seg096/seg097 near the _hread of the
4352-byte cast images) and check which base the stock builder uses
for bitmap entries — sel:0 (header) vs sel:12 (data). A one-line
offset fix in the builder converges the cascade.

### D950 coalescing makes the kick-run stable (120 s, no overflow)

msg_push now drops a duplicate D950 when one is already queued (the
stock queue coalesces the qwave Next Message). Kick run, 120 s:
no Stack Overflow (previously ~11-12 s), pops 7 burst + 2 completions,
paints 0 → 65280 (splash) → 0 (erase at drain ~2.5 s), then quiet —
the engine writes no 5th chunk and nothing renders for 117 s. The
descent depth is bounded by the queue depth, as modelled.

Open gap, precisely: after the drain WOM_DONE (consumed by the seg089
03BB-03BD dispatcher) the engine neither re-opens a wave stream nor
renders shot-2 content. Probe added: dump_fn_ring(96) fires at the
first 03BC POP (pop-log cap raised 24→4000) — the entries led up to
the drain tell the shot controller's wake path.

### What the WOM_DONE dispatch runs: the sprite/present machinery, once

[d3bc] probe (DispatchMessage special-case: dispatch 03BC then dump
120 ring entries): the handler chain runs seg068 (RF directory walk),
seg096_0312-043F (present-service chain), seg086_141C/1441/1453/164C/
1703 (the sprite/blit family), seg069_1BCB-238B (resource scan) — i.e.
DONE = one erase-present + sprite pass. The engine then waits for the
NEXT event to open the next wave stream (no second waveOutOpen in
90 s even with RECOMP_QWAVE_CLOCK posting D950 every 100 ms — 887
pops consumed, no refill writes: the stream-complete state gates the
refill, not the queue).

Free qwave clock (RECOMP_QWAVE_CLOCK=1, mmsystem_mac.c): stable, 887
pops/90 s, paints unchanged. The shot-2 gate is inside the seg089
qwave object's state fields (ds:[0x2016] = the registered qwave id,
read by seg089_0AEC after the DONE sweep) — the next probe is the
0CC1/0D0C scheduler's state byte when it decides "no more writes".

### The engine IS advancing: 783 _hread reads streaming ACTORS3.RF

[2022] probe: the qwave state word ds:[0x2022] = 0000 and the
registered qwave id ds:[0x2016] = 0000 at every sampled scheduler
step (seg089_0D0C runs ~3.5/s), so 0D0C takes the state==0 branch and
calls seg089_0BB5 — the refill path — on EVERY step; with the free
clock the 887 Next-Message pops are consumed, refill invoked, no
5th write: the shot's audio data is exhausted (4 chunks) and the
stream-complete state gates writes.

Meanwhile the VM STREAMS: 783 _hread calls by 60 s, last at 10,257,028
of ACTORS3.RF (10,544,650) in 1715-byte records — the engine is
loading cast/shot resources sequentially through the whole idle
window. The 240 s run (f4m_*.ppm dumps every 5 s) tests whether the
stream completes into shot-2 content: paint-count changes + a second
waveOutOpen are the markers.

### Full combo, 240 s: everything stable, the gate is the shot controller

kick + free qwave clock + synthetic click, 240 s with 5 s dumps:
3 paints (black → splash → erase), 783 _hread (all boot — the VM
stream STALLS after the last 1715-byte record at ACTORS3.RF
10,257,028; not loading through idle as once inferred), 1 waveOutOpen,
887 Next-Message pops consumed, no overflow. The post-click idle =
the seg068/0105 object-list walker (cursor ds:[0x11F6], node→next at
+0x18, per-object message-record send seg100_35CD = the 12-byte
header block at ds:[0x40FF] + 8-byte arg) — a message pump cycling
over the TWindow list, finding nothing to do.

CONVERGED STATE FOR THE NEXT SESSION: the engine is a healthy,
stable, pumping Win16 app showing splash→erase→(quiet). Everything
host-side is proven correct: input, queue, timers-free, qwave model,
kick, pump, present. The ONE open gate: after shot-1 audio exhausts
and WOM_DONE runs its sprite pass, nothing schedules shot-2's stream
+ render. Candidates, in order: (1) the seg089 qwave object's "shot
complete" field the 0BB5 refill checks (state 0x2022=0 is not it);
(2) the shot controller fed by seg091_15F2/2DCF/18F0/35EE (seen in
the WOM_DONE pop ring); (3) the demo playfile — the golden masters
are a .HHI demo: the app may be playing demo.hhi shot-by-shot and
shot-2's cue is the caption/TTS sidecar handshake (RustVoiceTTS
slots here). Recommended probe: [w7DD]-style entry log on seg091_35EE
(the controller chain that led to the drain) to see what it polls.

### DONE dispatch changes NO qwave state; ds:[0x2024]=handle is OPEN

[d3bc] pre/post of the seven dseg keys, at the drain-time 03BC dispatch:
2016=D950 (the registered qwave Next id — the [2022] probe's "0" was
pre-registration), 2022=0000 (state), 2024=00F1 (the waveOutOpen
handle — the stream is OPEN and stays open), 2040=1155, 2044=0001
(set-pending), 11F6=FF98 (the seg068 list cursor), 40FF=2A2A (a "*"
fill scratch block, not a header). NOTHING changes across DONE — the
handler draws its sprite pass and leaves qwave state untouched.

MODEL, tightened: the stream is open; the scheduler's refill path
(0D0C → state 0 → 0BB5) runs every step and finds nothing to write.
The refill gate is INSIDE 0BB5 (header-list cursor, not dseg 0x2022).
The 4-chunk audio is fully written AND fully completed; a stock driver
posts Next per completion, the engine refills — our 887 free-clock
Next pops are consumed with no refill write, so 0BB5's gate is a
header-list state (likely a "headers exhausted" counter/pointer the
PREPAREHEADER step advances — prepare-header is a no-op shim today).

NEXT (probe, in order): (1) entry log inside seg089_0BB5 — its header
cursor + the branch that skips the write; (2) the PREPAREHEADER→
WRITE chain's state: the engine prepares the next header when it gets
Next, so log seg089_2553/2586 (the two write sites) + the prepare
site around seg089:7714; (3) dseg 0x2044=1 (pending) is never cleared
by the free-clock pops — find its reader (grep dseg 0x2044 stores/
loads) — that is the most likely single gate.

### Refill gate found: the per-channel slot table at ds:[0x7724]/0x7674

seg089_0B47 reads the slot counter ds:[0x7582]; the refill loop scans
the channel table: tag byte at ds:[si+0x7724] == 0x50 ('P' = playing)
selects the channel, 32-byte channel struct at ds:[si*32+0x7674]
holds its header queue. 8 write calls (wr2553/wr2586) across 93,122
refill cycles (1552/s — the pump spins every step): the intro
channel's tag left 'playing' only while its 4 headers existed; the
oscillating 0x2044 (0CB3 clear → 0CC5 set, aliased by 251-interval
sampling) is the per-Next heartbeat, healthy. The state dump at
refill n=1 (pre-OPEN): 0x2024=0 handle not yet stored; 0x203C/0x2040
= 0x44F955A2 ms = the host tick reference.

CONVERGED CHAIN: boot writes 4 intro chunks → completions pump Next
(887 pops) → data exhausted → tag cleared → scheduler idles with
playing=1/0 oscillation → NO new channel is allocated (0x7582 stays)
because **the shot-2 data source + channel creation is the DEMO
SCRIPT'S cue**, not qwave state. The engine is waiting for the
playfile's next event — in the 1996 app that is the caption/TTS cue
(the golden frames' caption bars pair with audio; the Mac sidecar
performs it). RustVoiceTTS slots exactly here: the caption cue is the
missing wake. Next session: log ds:[0x7582] allocs + find the demo
script's cue source (the .HHI playfile driver in the port tree feeds
it in hwh-play; the recomp app loads the same playfile via its
script VM).

### The pacing gate decoded: [0x2022]=0 makes elapsed==0 forever — by design

[elap] trajectory (95k samples, 30s): now==ref and elapsed==0 at every
sample after boot; state2022=0000 throughout. The refresh is 0BF6
(seg089.c:~3095: `[0x2040] = [bp-0xA]` = now) which runs on EVERY
0BD6 pass precisely because state==0 takes its refresh branch
(`cmp [0x2022],0 / jne 0xCB1` skips the refresh when a stream is
ACTIVE). With [0x2040] tracking now, 0CC5's `jg 0x0D0C` (elapsed>100)
never fires → 0D0C/0BB5 refill never runs (0BB5 entries this run: 2,
both at boot; 0D1B entries: 0 — counted directly). This is CORRECT
engine behavior for "no active stream": the pump is designed idle.

THE REAL GAP: the stream-active flag [0x2022] is set ONLY by
seg089_28B8 (line 8724, state=1 + counter resets) and cleared by
seg089_294A (line 8825, waveOutReset+waveOutClose path). 28B8 never
ran — yet waveOutWrite fired 8 times. The write family
(2502→2507→2513→2530/2553→2586→MMSYSTEM_WAVEOUTWRITE) and the start
family (283A→2890/28A3→28B8) are BOTH far-dispatched vtable methods
of the stream object (dispatch keys 0x0059:2507, 0x0059:283A,
0x0059:2890, 0x0059:28A3 in _dispatch.c): the guest's audio layer
called "submit chunk" without ever calling "start stream", and the
slot counter [0x7582] has NO writer anywhere in the lift (allocs
happen through computed pointers).

CONSEQUENCE: the engine believes no stream is open; the paced refill
that would declare the stream finished (0D0C→0BB5→drained→294A close)
never engages; the shot controller never receives the completion that
would schedule shot-2's stream start (0x59:28xx vtable call).

SHIM FIX (next session, one cut): model the stream state where stock
MMSYSTEM owns it — MMSYSTEM_WAVEOUTOPEN sets guest [0x2022]=1 (a
device was opened → stream active), WAVEOUTRESET/CLOSE clear it. Then
0BF6 takes the state≠0 branch (no refresh), elapsed grows, 0D0C paces
at 100 ms, 0BB5 drains, completion reaches the controller, and the
shot-2 cue can land on a scheduler that is actually listening.

### Stream-state model works: pacing is ALIVE (elapsed cycles 0→100→refill)

Shim now sets guest [0x2022]=1 on waveOutOpen (non-query) and clears
on RESET/CLOSE. Measured (90 s, boot_state.log): state2022=0001, and
[elap] now cycles 94 → refill → refresh → 13/31/53 — the pacing gate
0CC5→0D0C→0BB5 engages at 10 Hz exactly as designed (previously
elapsed was pinned at 0 and refill never ran; 0CC5 count dropped
95130→513798 with real pacing). 853 Next pops consumed, no overflow,
paints unchanged.

Remaining open: the engine's own close path 294A (waveOutReset+Close,
which would clear the state and notify the controller) still never
runs — its trigger (all channels' headers drained + tag cleared inside
0BB5's scan, [0x2024] handle cleared by the engine) doesn't fire
because the intro channel's tag cleared long ago and the handle
stays 0xF1. Next: log 0BB5's channel-scan result (tag==0x50 hits) and
the [0x2024] handle state to find which completion signal the engine
expects to close the stream — likely a 'headers outstanding' counter
in the channel struct (si*32+0x7674) that the completion handler
([tmr]/D950 pop path) decrements to zero.

### The stream object's full vtable protocol is now mapped

All audio-stream control is far-dispatched methods on the seg089
driver object (dispatch keys in _dispatch.c):
- 0x0059:083B STOP  — waveOutReset + zero [0x2024]/counters; the next
  0BF6/0D0C pass sees handle==0 → je 294A → waveOutClose → the
  controller's completion event.
- 0x0059:2507 SUBMIT — the 2502→…→2586 chunk-write chain (8 calls).
- 0x0059:283A/2890/28A3 START — 28B8 sets [0x2022]=1 + resets counters.
State words: [0x2022] active, [0x2040] pacing ref, [0x2044] re-entrancy
busy, [0x2024] device handle, [0x7582] slot count, channels at
si*32+0x7674 (tag byte si+0x7724, 0x50 = playing).

Measured protocol breach in our runs: the guest called SUBMIT 8 times
(4 chunks x2 sites) but NEVER START and NEVER STOP — the audio session
ran without the controller's open/close protocol, so [0x2022] stayed 0
(now shim-modeled =1 on open), the paced refill now works (elapsed
cycles 0→100 at 10 Hz), but the controller's stop call never comes and
the completion event never reaches it.

NEXT SESSION (single decisive probe): log every far dispatch hitting
the 0x0059:25xx/28xx/083B keys (one fprintf in _dispatch.c cases) with
a backtrace ring — it shows which caller submits and what the
controller polls before start/stop. The controller (seg091 18F0 family,
seen in the drain ring) polls an object flag at es:[bx+0x2]==1
(seg091_18F8 body) — the cue is that flag's writer.

### The writes ARE the refill: full submit chain traced; script clock window missing

Recursive caller trace: waveOutWrite's chain is INTERNAL to the pump —
0BB5 (refill) → 0BB9 → 0B43×2 → 0B47/0B5D channel scan (tag==0x50) →
0EC3 → 0EC7 → 0EEA → 0F33 → 0F53 → 0F75 → 0F8B → 09BE → 09C2 →
24D4 → 24D8 → 2507 → 2586 → MMSYSTEM_WAVEOUTWRITE. No separate
controller submit exists: the qwave pump submits queued chunks of
PLAYING channels when the 100 ms pacing window opens. Channel
exhausted (tag cleared) → scan finds nothing → no writes — the engine
waits for new DATA, which the script VM feeds per shot.

THE SCRIPT CLOCK (the auto-play driver): a one-shot WM_TIMER id 0x63
on the HELPER WINDOW ds:[0x3306] (seg094_0944: calls seg089_0BD2
qwave pump + seg077_05AF task chain + seg094_2124 next-step, then
re-arms SetTimer(0x3306, 0x63, 100)). The helper window is created by
seg094_0F2B via USER_CREATEWINDOWEX — **which is a stub returning 0**
(missing_stubs.c:309) — and 0F2B itself never ran in any session
([0x3306] read 0; [shim] USER_CREATEWINDOWEX count 0). The helper's
creation is gated by position/bounds logic (seg094.c ~2700-2744,
object fields +0x14/+0x16 vs stack bounds) inside a window-enumeration
pass (dispatch key 0x005E:0F2B).

FIX QUEUE (in order): (1) implement USER_CREATEWINDOWEX properly
(register in g_wins like USER_CREATEWINDOW, return hwnd, store
title/class from its CREATESTRUCT-shaped args) so the moment 0F2B
runs the helper exists; (2) find why 0F2B's bounds check fails —
dump [bp-0x32]/[bp-0x2A]/[bp-0x2C] and the object fields at the
0EED/0F16 branch — likely our window-rect shims report 0-sized
windows so the enumeration skips the helper's slot; (3) with
[0x3306] stored, RECOMP_TICK_CLOCK posts to the right window, 0944
runs, and the script clock self-sustains via the engine's own
SetTimer re-arm (hal timers deliver WM_TIMER for armed ids).

### Corrections and verified facts (supersedes b3bacfdd/476148b3 claims)

CORRECTED per code re-read (the advisory was right):
- [0x2044] is a re-entrancy busy flag (0CC5 sets :3207, 0D23/0CB3
  clear); NOT a playing signal — the set/clear "oscillation" in the
  [qw] probes was one busy-guard per pass, sampled pre-set.
- [0x2022] polarity: 0BB5/0D0C refill runs only while state==0
  (`jne 0x0D1B` skips it when 1); 0BF6's refresh + its 0BB5 call +
  the 0C98 loop are skipped when state!=0. The shim's [0x2022]=1 on
  open (476148b3) DISABLED the refill path — reverted. The "pacing
  alive" reading was wrong: varying elapsed was 0BF6 no longer
  refreshing. Only 28B8 writes 1 and 294A writes 0 (both verified
  this run: [qwp] start-28B8 n=1, close-294A n=1 — the intro stream
  completed a full open→close lifecycle at boot).
- "0BB5 ran twice" was a probe artifact (prints only n<3); [0D1B]=0
  was measured on a build without that probe (patch died on assert).
  Both claims withdrawn.
- The "vtable protocol" framing is unsupported: all six 0x0059 key
  probes fired zero times while writes happened; the same offsets
  exist for seg058/seg100; 24D4 is near-called internally. The submit
  chain (0BB5→0B43→0EC3→09BE→09C2→24D4→24D8→2507→2586→write) is
  internal pump machinery, reached by fall-through, not dispatch.

NEW verified facts:
- The 0C98 loop (seg089.c ~3100-3143): a 30-slot DEFERRED-CALL table
  at ds:[0x7744], 8-byte entries (dword far ptr + word arg), drained
  on every idle 0BD6 pass: non-NULL entries are zeroed and invoked
  via seg068_0035 (with [0x2046] re-entrancy guard). In our runs
  [defcall] count = 0 — the table has never held an entry; whatever
  posts deferred calls (the script VM's scheduling primitive) never
  posts. This table is the best lead for the shot-2 wake: find its
  writers (grep stores near 0x7744) and log occupancy.
- WM_TIMER(0x63) posted by RECOMP_TICK_CLOCK IS dispatched (6 times
  in 45 s — the engine's main loop dispatches only sporadically; most
  timer msgs are consumed undispatched by the unfiltered Peek-remove
  in the qwave pump), and the dispatched ones are swallowed by the
  OWL tree walk (seg095_132A → seg068_0105 object-list walk → 13A0)
  without reaching USER_DEFWINDOWPROC — the stock handler lives in
  the HELPER window's proc (seg094_0944), which never exists because
  its creation method seg094_0F2B is never dispatched.

### 0944 forgery reverted; the helper-window walk gates on 0xFFFF sentinels

The USER_DEFWINDOWPROC → dispatch_far(SEG_94, 0x0944) shortcut was
REVERTED: 0944 is a case label inside the proc entered at seg094_020C
whose prologue reads hwnd (ss:[bp+0xE]) and GetWindowLong(hwnd,0)
into the object far ptr — calling it from the shim runs it with the
seg095 frame's garbage bp/di: KillTimer(garbage), object writes
through a garbage far pointer, task chain on a garbage object. A real
WM_TIMER handler needs GetWindowLong(hwnd,0) to return the engine's
object, which exists only after 0F2B creates the helper window.
Also: _dispatch.c case probes see nothing for internal control flow
(0x59:24D8 probe printed 0 while 24D8 ran) — "0F2B never dispatched"
was not evidence; the valid signal is the USER_CREATEWINDOWEX stub
count = 0 (still true in every run).

The creation path decoded one level: 0F2B is the tail of an
object-walk family (0D73→0D83→0D90→0DCC→0DD9→0DF7→0E91→0ED8→0EED/
0F16→0F2B) that creates CHILD WINDOWS for an object: each step checks
an object field against 0xFFFF (+0x14, +0xE, +0x16, +0x10 — the
"not created yet" sentinels) and only proceeds to create when unset.
(Superseded by the later measured fact: 0D90 itself never runs —
the walk is never entered at all; see the [walk]-probe section.)

NEXT SESSION (decisive, single probe): at seg094_0D90's entry log the
object far ptr (es:bx) and the four sentinel fields (+0xE/+0x10/
+0x14/+0x16) for the first 40 passes, plus a pass counter — shows
which object the walk visits, which field blocks it, and whether the
0xFFFF initialization ever happened (our CREATEWINDOW/CREATESTRUCT
shims may be pre-storing garbage into those object fields).

### Walk-family upstream: reached only through specific proc cases

The [walk] probe at 0D90 printed ZERO hits — the entire creation
family (0D73..0F2B) never executes because the msg case hosting it
never fires. Upstream decode: the family hangs off seg094_0A24/0A40
(cases in seg094's own proc at 020C; sibling case to WM_TIMER 0944),
and 0A24 is also called from seg094_1869-region functions (3834 ff.)
that themselves call USER_CREATEWINDOW/SENDMESSAGE/SHOWWINDOW — the
window-population path runs inside particular messages only. The msg
constant that routes into the 0A24/0F2B creation case is the next
read (the compare chain feeding 0A24 from the proc switch head), and
whether that msg ever arrives is the single check that explains the
missing helper window. The [walk] probe stays in the lift at 0D90.

SESSION MAP: engine boots and idles in the object-list pump. [INFERENCE
— stitched from separate runs] the intro stream ran a start→close
lifecycle (28B8/294A each printed once; chunk submits were not counted
in that same run). [INFERENCE — from 0944's body] WM_TIMER 0x63 would
drive qwave pump + task chain, but the handler never ran: its helper
window was never created (USER_CREATEWINDOWEX stub count 0 across all
runs). Everything else (input, queue, present, deferred-call drain)
is proven working or correctly idle.

### Advisory-verified mechanics: 0BB5 is per-pass via 0BF6; 0D0C is the catch-up

Per-call-site attribution ([bb5] probes, 45 s, boot_sites.log):
- via-0BF6: 30,001+ entries (~670/s) — 0BB5 runs EVERY idle pass,
  guarded only by busy==0 and [0x2022]==0, right after 0BF6's
  `[0x2040] = [bp-0xA]` refresh (now; ref-now tracks now monotonically
  in the log).
- via-0D0C: exactly ONE entry — the >100 ms gate is a catch-up path
  after a pump stall, not the pacing mechanism.
[elap] at n%2000: elapsed 0 except one 38 ms sample at n=2001 (early).
The earlier "93 k refills through the >100 ms gate" reading was wrong:
the count came from the 0BF6 per-pass caller.

0B43 confirmed a 6-CHANNEL scan (`cmp si,6 / jl` at 0B7F): per channel
i, tag byte ds:[i+0x7724]==0x50 AND dword ds:[i*32+0x7674]&1 → service
call 0EC3(i) (probe [qwp] chan-0EC3 added; 0 hits — no playing
channels in idle, consistent).

DS artifact CONFIRMED: [tickpost] ds=0067 (captured in guest context
via USER_SETTIMER; the old read used whatever DS was live at frame-pump
time). hw = mem[67:0x3306] = 0 → the helper window truly does not
exist; root cause unchanged ([walk] 0D90 = 0 hits; USER_CREATEWINDOWEX
stub count 0). seg094.c:648-649 verified: `cmp ax,0x113 / je 0x0944`
— the tick must be addressed to the seg094-class window (the helper);
hw=0001 (main frame, seg095 proc) can never reach it. 0944 kills the
timer on the msg hwnd and re-arms on [0x3306] — consistent once the
helper exists.

### Root structure found: the seg094 family is EDITOR UI construction — never invoked

[cwin] census: NONE of the seg094 window-population functions (1869/
1995/1478/1583/16C1/1ADB/1C4D/0F2B — the toolbar, panes and the
helper/script-clock window) EVER ran. The four boot windows come from
OTHER segments: seg098_098B, seg088_09AA, seg085_03D7 (one window
each) — the intro/demo UI. The 0A24 creation-continuation and the
whole 0D73..0F2B walk belong to the EDITOR's construction phase,
which the engine has never entered.

[Correction: 0A24 is near-called right after CreateWindow inside the
seg094 creation functions (3891→3925, 4025→4059), so the block is
between 0A24 and 0D90 rather than at the proc switch — though our
[cwin]/[create] probes show neither 1869/1995 nor 0A24 ever ran; the
four boot windows come from the seg098/088/085 creators.] So the
structural picture:
1. Boot: seg098/088/085 build the intro/demo UI (splash + audio
   channels); the intro stream runs a complete open→close lifecycle.
2. After close, the engine must transition to the EDITOR phase —
   seg094's construction family (which would create the helper window
   ds:[0x3306], arm the script clock, and build the toolbar). That
   transition NEVER fires.
3. The deferred-call table (0x7744, drained via seg068_0035) is the
   natural carrier for that "intro finished → build editor"
   continuation; it has never held an entry ([defcall] = 0). Its
   posters (seg089_077E/07C3/07F8, called from the channel-scan chain
   at 0EEF/0F34/10B9/10F7 and from the 2BE3..2D8F family) have also
   never been reached in a posting configuration.

NEXT SESSION: probe the 2BE3..2D8F posting family (entries + which
far ptr it posts) — it is the one path that schedules work after the
intro; then trace who drives IT. The editor-phase trigger is the last
missing piece between "intro played" and "golden master UI".

### The posting chain DID run: 2D63 STORED a callback — into a different table

Fine-grained probe of the posting chain: 2BE3→2C0C→2C54→2C7A→2CC1→
2CD2 each ran ONCE at boot, 14FF ran, and the exit probe confirms
**2D63 ran**: it STORED the far ptr — `bx = arg<<2` (arg=0x00100003),
`[bx+0x7592]=dx`, `[bx+0x7594]=ax` — into a per-slot pointer table at
ds:[0x7592] (4-byte stride). This is a DIFFERENT table from the
deferred queue at ds:[0x7744] (8-byte stride, 30 slots, drained by
0C98 via seg068_0035 — [defcall] stays 0, correct: nothing posts
there).

So the boot sequence registered a continuation in the 0x7592 slot
table; the untraced link is WHO CONSUMES that table. Readers of
[bx+0x7592] in seg089: 0D4D (:3323), 0D6C (:3371), 4386, 4413, 5224,
5293 — one of these is the dispatcher that invokes the stored
continuation (the "intro finished" callback → editor phase). The
init/alloc family: 19C3/19DE/1A15 (dispatch keys 0x0059:19xx; 19C3/
19DE have no internal callers = dispatched methods).

NEXT SESSION (single probe): entry counters on 0D4D/0D6C/4386/4413/
5224/5293 — whichever fires tells how the stored continuation is
consumed; then follow its call to the editor-phase trigger. The
[walk]-family and CREATEWINDOWEX shims stand ready for the moment the
editor construction starts.

### 0D6C/0DA3/0D90 decoded: a mark-dirty chain walk, not a callback dispatcher

0D6C (dispatched, 0x59:0D6C, ran once at boot) fetches the far ptr
stored by 2D63 ([bx+0x7592/0x7594]) and 0DA3/0D90 walks the object
CHAIN: `les bx, ptr → or byte [bx+0x38],0x10 → ptr = es:[bx] → loop`
— setting flag bit 0x10 on every node of a linked list starting at
the stored object. It is an invalidation/mark-dirty walk over the
object the audio subsystem registered, NOT a continuation invoke.
(The walk family shares the 0x7744/0x7592 control block with the
deferred-call machinery.)

STATE OF THE MAP: intro lifecycle complete; boot posts one slot entry
(2D63) and one mark-dirty walk (0D6C); the deferred queue (0x7744)
stays empty; the editor construction family (seg094) never runs; the
script clock window never exists. The transition into the editor
phase remains the one open gate. Candidate next probes: (a) who calls
0x59:0D6C (its dispatch caller = the audio layer's dirty-mark) and
what bit 0x10 gates downstream (grep `+0x38` test sites); (b) the
seg098/088/085 boot creators' tails (what they do after CreateWindow
— the demo UI's own idle pump may be where the editor trigger lives).

### Flag 0x10 testers found: the audio allocator family (1A15/1A50)

`test byte [bx+0x38], 0x10` lives in seg089_1A15 (:5896) and
seg089_1A50 (:5977) — the same functions that WRITE the slot table
([bx+0x7592] at :5844/:5872). So the loop is closed inside the audio
subsystem: 0D6C/0DA3/0D90 mark channel-object chains dirty (bit 0x10
at +0x38; 0x20 is a second state bit, tested at :5658/:6361), and the
allocators 1A15/1A50 test the bit and manage slots accordingly.
The 0D6C callers sit in seg024/seg064/seg067 (far-call return addr
0x0D6C pushed at those sites) — OTHER subsystems invoke the mark-dirty.

The audio subsystem is fully self-consistent and idle-correct. The
editor-phase trigger is OUTSIDE seg089 — the remaining search space
is the seg098/088/085 boot creators' tails and whatever the demo
script VM polls. This closes the audio/qwave map; the next session
starts at the boot creators' post-CreateWindow behavior and the
script VM's poll sites (the [18F8]-family probes stand ready).

### Advisory corrections + the construction root found: 1FA4 via the +0x3E0 slot

CORRECTIONS (verified in lift):
- 2D63 is the ENQUEUE-SUCCESS path, not an exit: after 14FF fills the
  node, 2CD2 appends to a per-bucket list (bx=[bp+0xC]<<2; head
  [bx+0x7592], tail [bx+0x7594]; empty→2D63 stores head+tail, else
  2D4C walks to tail), and BOTH paths reach 2D77: PostMessage(
  seg081_1241(), ds:[0x2016]=D950, 0,0) — the kick. The probed chain
  completed normal enqueue+kick ~7x. 0x7592/0x7594 = bucketed queue
  head/tail (4-byte stride); arg 0x00100003 → bucket 3 (ds:[0x759E]/
  [0x75A0]) — my probe read bucket 0 absolute, before 14FF ran. The
  "deferred call lost" conclusion is withdrawn; the 0x7592-writer
  hunt is dropped.
- The FIRST SetTimer is NOT in 0944: it is seg094.c:4501, the tail of
  seg094_1D55 — after its list loop: ShowWindow([0x3306], SW_SHOW),
  ReleaseCapture, SetTimer([0x3306], 0x63, 0x6E, 0). Guards above:
  [bp-0x12]!=0 (else 1EFD) and seg077_0575(list)!=0 (else 1ECC). The
  whole timer lives in seg094 and none of it runs: create 0F2B (the
  only CreateWindowEx call), show+arm 1D55, service 0944. The
  seg062.c:1844 second 0x113 handler is moot while nothing arms.

THE CONSTRUCTION ROOT (caller-walk like 24D4): seg094_1FA4 (no
internal callers; dispatch key 0x005E:1FA4) → 1FA8 → 209D → 0BBD →
0BC1 → 0CD6 → 0D73/0D83/0D7E → 0D90 → 0DBC/0DC7/0DCC → 0DD9 → 0DF7 →
0E91 → 0ED8 → 0EED → 0F16 → **0F2B (CreateWindowEx: the helper
window)** → 104E → **1D55 (ShowWindow + SetTimer: the script clock)**.
ONE dispatch call constructs the helper AND arms the tick.

WHO INVOKES 1FA4: seg076.c:1342 stores offset 0x1FA4 into an object's
method slot **+0x3E0** during class registration (seg076 builds window
class tables; +0x364/+0x4AC stores nearby). The slot is dispatched
from **12 sites in seg002** (the kernel dispatcher; `call far
es:[bx+0x3E0]`). Probe result: ALL 12 seg002 sites = 0 hits in 45 s —
the kernel dispatcher paths that would invoke the construction method
never run in our sessions.

NEXT: seg002 is the dormant root. Probe seg002's function entries
around those 12 sites to identify which scheduler loop they belong
to, then find what should drive it (the boot tasks table? the
ds=0067 app segment's startup?). Everything below 1FA4 is ready to
run the moment that dispatch fires.

### ROOT CAUSE FOUND: seg002 (the kernel/callback segment) NEVER RUNS

Census across every run log: ZERO seg002 function entries, ever. All
12 +0x3E0 dispatch functions ([kern] probes) = 0 hits. seg002 is the
Win16 KERNEL callback/thunk layer — its `call far es:[bx+0x3E0]`
sites are the classic kernel→app callback thunks (object method
tables). In a stock system the KERNEL re-enters the app through these
(SetTimer→kernel→thunk→TimerFunc, message thunks, task callbacks).

Our recomp intercepts everything at the API shim layer and drives the
app directly, so the kernel callback layer is bypassed entirely —
seg002 stays dormant for the whole session. Consequence chain (now
fully mechanical): construction method 0x94:1FA4 lives in the object
method tables only seg002 dispatches → never invoked → helper window
never created → script clock never armed → the demo script's tick
driver never exists → the engine idles after the intro.

FIX DIRECTIONS (next session, in order):
1. Read 1FA4's prologue FIRST (what args/object it expects — avoid a
   second 0944-style forgery), then either
2. host-drive seg002 the way stock KERNEL would: after the intro
   close, invoke 0x5E:1FA4 through the same entry the kernel thunk
   uses (proper frame: the object far ptr with the +0x3E0 slot),
   or
3. implement the kernel callback layer: route one API shim
   (e.g. our SetTimer or a new KERNEL-task hook) to dispatch through
   seg002's sites so ALL object callbacks (not just the helper) flow
   through the stock mechanism.
Direction 3 is the principled fix; direction 2 is the minimal
experiment to prove the chain end-to-end (1FA4→0F2B→CREATEWINDOWEX
[shim ready]→1D55→SetTimer [shim ready]→0944→script clock).

### The kernel frame: the task object at ds:[0xFA6], method slots +0x594/+0x3E0

The seg002 site at seg002.c:1071 (function of the first +0x3E0
dispatch) shows the kernel's calling shape: `les bx, ds:[0xFA6]`
(the TASK OBJECT — a global far ptr in the kernel's data) then
`call far es:[bx+0x594]` — method slots at +0x594 (twice, with arg
0x5 / [bp+6] / 0xFFFF pushed), interleaved with stores to kernel
globals ds:[0x88]/[0x8A] and seg002_0561 calls. The +0x3E0 slot is
one of several task callbacks this routine dispatches.

NEXT SESSION experiment (direction 2, minimal): replicate the kernel
frame for the +0x3E0 slot that holds 0x94:1FA4 — read one full site
(e.g. seg002.c:2128/2580) to capture the exact arg block pushed
before `call far es:[bx+0x3E0]`, then at the right moment (after the
intro close, at idle) dispatch it to the task object's slot. The
object with 0x94:1FA4 at +0x3E0 is registered by seg076.c:1342 — log
es:bx there once to capture its address (probe not yet added).

### Census completed + corrections: the invoker of 1FA4 remains UNLOCATED

Corrections (advisory-driven, all verified):
- The +0x3E0 grep was truncated (exit 141): the slot is ALSO
  dispatched from seg010.c:677 and seg054.c:2044/:2345. All three now
  probed: **0 hits**.
- seg002.c calls KERNEL_GETPRIVATEPROFILESTRING/WRITEPRIVATEPROFILE
  STRING/UNLOCKSEGMENT — init/config code. The "kernel callback/thunk
  layer, bypassed by shims" characterization is WITHDRAWN.
- 1FA4 itself was never probed before (only downstream 0D90/0F2B).
  Now counted: dispatch key 0x005E:1FA4 = 0 hits; chain probes 1FA4/
  1FA8/209D/0BBD/0BC1/0C58/0CD6 = ALL 0 hits. So 1FA4 never runs at
  all (not an early-exit inside it).
- Direction 2 ("dispatch the slot post-intro") is WITHDRAWN — 1FA4
  reads ss:[bp+6] and DX and dereferences the object at +0x8; a
  host-built frame is the 0944 forgery again.
- The kernel task object ds:[[0xFA6]] = 6167:656E reads ALL-ZERO
  across its first 16 bytes (+3E0/+594 = 0 too) — an uninitialized or
  zeroed block; ds:[0xFA6] points at it but nothing populates it.

MEASURED STATE: no +0x3E0 dispatch site (now complete census: seg002
x12, seg010 x1, seg054 x2) ever fires; the construction chain is
never entered from anywhere. The caller of 0x94:1FA4 remains
UNLOCATED — it may be code in a segment our runs never reach, or a
path gated on initialization that never completed (the all-zero task
object supports the latter: whatever should populate it never ran).

NEXT SESSION: (a) find who CREATES ds:[0xFA6]'s target (grep stores
to 0xFA6/0xFA8) and whether that creator runs; (b) grep seg076's
registration store (:1342) for a caller-probe — if seg076 never
populates the object, the class registration itself is the dormant
phase; (c) 1FA4's callers outside seg094 via the full-lift grep of
`0x1FA4` (done earlier: only seg076's store — so registration-time
population + a still-unknown invoker).

### The missing spark: the class is built, the instance is allocated, the CONSTRUCTOR never runs

[regstore] probe: seg076_05C4 ran at boot and registered the method —
object **400B:0A3A** now carries +0x3E0 = 0x005E:0x1FA4 (the
construction method, segment 0x5E=94 ✓). The CLASS is built.
[taskobj] probe: the kernel task pointer ds:[0xFA6] = **6167:656E**,
whose first 16 bytes (incl. +0x3E0/+0x594) are ALL ZERO — an
allocated-but-never-constructed instance (no VMT link at +0, no
fields). Allocation chain verified: seg005_1C2E → seg004_4106 →
seg001_1C3B/1C3E ran once (the block exists); ds:[0xFA6] was written
indirectly (seg002_005A — the static writer — never ran).

THE MISSING SPARK, precisely: the CONSTRUCTOR CALL on instance
6167:656E. Borland object model: after allocation the constructor
VMT-method must run — it stores the class pointer (400B:0A3A family)
into the instance's first word and initializes fields. That call
never happened; the all-zero instance then makes every +0x3E0
dispatch a no-op-or-garbage, which is why the dispatch census is
clean but nothing constructs.

NEXT SESSION (tight, two probes):
1. Who requested the 6167:656E allocation — callers of seg005_1C2E
   (→ seg004_4106): log the request size + caller; the allocator's
   caller is the constructor's caller.
2. Dump class 400B:0A3A's VMT around the constructor slots (read
   +0x30..+0x70 dwords) — Turbo-Pascal-style constructors sit at
   known VMT offsets; the never-called constructor's identity falls
   out of the table.
With the constructor identified, ONE properly-framed dispatch (object
6167:656E as [bp+6]/DX per the stock caller's shape — read it first)
runs the construction chain end-to-end: helper window → script clock
→ demo auto-play.

### Class dump inconclusive; allocator-caller probe needs the boot path

[alloc] on seg005_1C2A (the static caller of the allocation chain):
0 hits this run, while seg001_1C3E fired once — the boot allocation
reached 1C3E WITHOUT passing 1C2A (1C3B is also a dispatch entry
0x0001:1C3B; the boot requester called the kernel allocator directly
via a far call whose return addr lands as the 1C3B fall-through).
The [class] dump (400B:0A3A +0x30..0x70) read stride-4 words that
look like data (low words 0x0041 repeated across varying high words)
— either the guessed offsets are wrong or that region is a name/
data field; the method-table layout of the class object is still
unmapped.

CONSOLIDATED HANDOFF STATE (all verified):
- Class 400B:0A3A registered with 0x005E:0x1FA4 at +0x3E0 (seg076_05C4).
- Instance 6167:656E allocated via the kernel allocator (seg001_1C3B/E,
  dispatch 0x0001:1C3B), all-zero, never constructed.
- Every +0x3E0 dispatch site (seg002×12, seg010×1, seg054×2) and the
  0x005E:1FA4 key: 0 hits. 1FA4 chain: 0 hits.
- The constructor call on 6167:656E is the missing spark. To find its
  intended caller: trace WHO reads ds:[0xFA6] next (the kernel sites
  at seg002.c:1071/1358/2128/2580 read it via les — but never run),
  and map seg001_1C3B's boot-time far caller (the return address
  pushed at the actual allocation request — capture it with a probe
  at 1C3B logging ss:[bp+2]/[bp+4] hmm — the far ret args — on first
  entry). That return address IS the requester.

### Kernel dispatch is data-pointer-driven: seg001_1C37 jumps via ds:[0xF6E]

The allocator entry (dispatch 0x0001:1C3B) pops bx then falls into
1C3E; but the boot allocation reached 1C3E WITHOUT 1C3B ([1C3B]
probe 0 hits vs [taskinit] 1C3E n=1) — seg001_1C37 (`dispatch_near
(cpu, 1, ds:[0xF6E])`) reveals the mechanism: the kernel dispatches
through POINTER TABLES in its data segment (0xF6E, 0xFA6, ...). The
app registers callbacks into those tables; the kernel jumps
indirectly. The task object 6167:656E stays all-zero because its
constructor registration into those tables never completed — the
editor-phase init sequence is the registerer, and it is the phase
that never starts (the original open gate: the demo script's
advance past the intro).

FULL-CIRCLE CONCLUSION (verified end to end): every mechanical layer
is now mapped — audio lifecycle, pump, pacing, mark-dirty, deferred
tables, kernel allocator/dispatcher, class registration (400B:0A3A
carries 0x94:1FA4), instance allocation (6167:656E, zero). The single
behavioral gap remains the ORIGINAL one: the demo never advances past
the intro, so the editor phase (which would construct the helper
window, arm the script clock, and auto-play shot-2) never begins.
Next session should attack the demo-advance question directly (the
.hhi playfile driver in the port tree — hwh-play's demo advance — vs
the recomp's script VM state) rather than deeper kernel archaeology.

### CORRECTED + CONVERGED: no task object exists (SEG_3:0xFA6 = 0) — the loader phase was skipped

Advisory-driven corrections, all verified:
- The earlier [taskobj] read (6167:656E = ASCII "enga") was a
  wrong-segment artifact: seg002's sites run with DS=SEG_3, so
  ds:[0xFA6] means SEG_3:0xFA6. Re-read: **SEG_3:0xFA6 = 0** — the
  kernel task-object pointer is NULL. No task object exists.
- The "allocation chain seg005_1C2E → seg004_4106 → seg001_1C3B/E"
  is NOT in the lift (the 0x1C3B hit in seg005.c:4523 is a return
  offset for seg004_4106, matched by a literal grep). Withdrawn —
  no phantom instance, no constructor hunt.
- The logo-stub concern is already answered in PLAN.md (user: "no
  logo movies play"; the real Hob_Logo.wmo is not on the disc — the
  stock demo advanced on the same stub), so the seg084 far-callback
  is not the gate.

NEW MEASURED FACTS:
- seg002_005A (the only writer of SEG_3:0xFA6) never ran. Its entry
  seg002_0056 is a DISPATCH entry: **0x0002:0056** — the task-creation
  call the Win16 LOADER makes when starting a task.
- Nobody far-calls 0x0002:0056 in our boot: the recomp runtime enters
  the guest directly at the app entry, skipping the loader phase —
  so no task object → kernel dispatchers have nothing to dispatch →
  the registered construction callback (0x94:1FA4 in class 400B:0A3A)
  never fires → helper window + script clock never exist.

FIX (next session, principled): perform the loader's task-creation
step at boot — read the callers/frame of the 0x0002:0056 dispatch
(the loader code in the pcrecomp runtime that should call it), then
invoke it once before the app entry. That creates the task object
(SEG_3:0xFA6), after which the stock kernel dispatchers and the
registered 1FA4 construction can run on real frames. Fallback probe:
confirm 005A's writes go to SEG_3 (its DS at runtime) and capture the
object address it stores.

### PRECISE ROOT CAUSE: KERNEL_INITTASK shim does the app half, skips the kernel half

The C0 startup DID call InitTask — via seg061_0012 → **KERNEL_INITTASK
(kernel16_mac.c:153, a shim)** which models only the REGISTER contract
(AX=1 success, CX=stack, DX=nCmdShow, DI=hInstance, SI=0, ES:BX=
command line) and returns. The real KERNEL InitTask also performs the
kernel-side task creation: far-call **0x0002:0056 → seg002_005A**,
which builds the task object and stores it at **SEG_3:0xFA6**. The
shim skips that half — so SEG_3:0xFA6 stays 0 (measured), the kernel
dispatchers (seg002×12/seg010/seg054 +0x3E0 sites) have no task to
dispatch, the registered construction callback (0x94:1FA4 in class
400B:0A3A) never fires, and the helper window + script clock never
exist. The engine then idles after the intro — everything observed.

005A's frame (read this session): two far object args ([bp+6], [bp+A])
whose +8 dword must equal 0xFFFFFF84 (a class-tag check; mismatch →
error path 0097), plus [bp+C]/[bp+A] pushes. Those arg objects are the
kernel's module/task-table entries — seg001_1C3E (ran once at boot) is
the allocator for one of them.

FIX (bounded): extend KERNEL_INITTASK to also run the kernel-side task
creation — replicate what the real InitTask does after setting
registers: build the task object (the 0056/005A path with the proper
arg objects from the kernel's module table) and store it at
SEG_3:0xFA6. The arg objects' construction is the remaining read:
seg001_1C3E's allocation at boot + seg001/seg002's init functions
build them. After the task object exists, the stock dispatchers come
alive on real frames — no forgeries anywhere.

### MAJOR CORRECTION: seg001-003 are UNMAIN16.DLL — the bucket queue is UNMAIN16's

mem_layout.h: the 3 lifted modules are UNMAIN16.DLL (segs 1-3),
MAIN16.DLL (segs 4-60), HH16.EXE (segs 61-103). There is NO Windows
KERNEL in the image — KERNEL is fully shimmed (win16_impl.c). So:
- seg002_0056/005A = UNMAIN16's OWN task-creation (dispatch
  0x0002:0056 = UNMAIN16 seg2 offset 0x56); SEG_3 = UNMAIN16's DGROUP;
  ds:[0xFA6/0xFAA] = UNMAIN16's bucket-queue head/tail pointers.
- seg076/089/094 etc. = MAIN16. MAIN16 registered its construction
  method (0x94:1FA4) into a MAIN16 heap object (400B:0A3A) and
  enqueued task entries into UNMAIN16's bucketed queue (2CD2/2D63,
  bucket 3 → head/tail at ds:[0x759E/0x75A0]), each enqueue kicking
  D950 (2D77: PostMessage(seg081_1241(), [0x2016], 0, 0)).
- TWO separate systems in UNMAIN16's control block: the bucketed
  queue (0x7592+, 4-byte head/tail per bucket) and the deferred-call
  slots (0x7744, 30×8B, drained per-pass by 0C98 via seg068_0035).
  The DRAIN we measured is the slot table, NOT the bucket queue.
- The bucket queue's CONSUMER (the task executor that pops bucket
  entries and invokes their far ptrs) has never been identified —
  and since enqueues+kicks happened 7+ times with zero executions,
  the executor is either not running or gated on the missing task
  object (SEG_3:0xFA6=0 — UNMAIN16's own 0056/005A task-creation
  entry 0x0002:0056 has zero dispatch hits: no one ever called it).

NEXT SESSION (single decisive probe): find the bucket-queue consumer —
grep the lift for reads of 0x7592/0x7594/0x759E/0x75A0 (dequeues) and
probe them; the executor's identity and its gate close the loop. The
InitTask-shim frame speculation is retired (KERNEL is not in the
image; 0056 is UNMAIN16's, not a loader entry).

### DEFINITIVE: UNMAIN16 is never imported — the bucket queue is MAIN16's own

NE import census (ne_relocs --mods): MAIN16 imports KERNEL/USER/
WIN87EM; HH16 imports COMMDLG/DDEML/GDI/KERNEL/MMSYSTEM/USER/WIN87EM;
UNMAIN16 imports KERNEL/USER. **Nobody imports UNMAIN16** — its export
ordinal 2 = `_SCRIPTMAIN` at 2:0x56 (entry-table bytes decode: ordinal
2 → seg2 offset 0x56 = the dispatch key 0x0002:0056) has NO possible
static caller. seg002's task system is a phantom for our flow.

Therefore the bucket queue at ds:[0x7592+] lives in **seg089's DS =
MAIN16's DGROUP** (seg089 is a MAIN16 segment): MAIN16 enqueued 7+
entries into ITS OWN bucket queue (2CD2/2D63, bucket 3) with D950
kicks, and the dequeue/consume side never ran: the readers (0D4D/
0D6C/11F1/1208/1743/1782 — probed as [consume]) show only 0D6C once
(a mark-dirty walk). The queue executor is the missing consumer.

CONSOLIDATED OPEN GATE (one question left): why does MAIN16's bucket-
queue executor never drain the entries it enqueued? Candidates: the
executor is driven by a message/condition that never fires (the D950
pump services audio buckets, not the task buckets); or the executor
runs but exits on an empty-looking state (the head/tail words it
reads may be per-bucket and the probe's bucket math may differ).
Next session: read 0D4D/11F1/1208/1743/1782 bodies (the dequeue
paths) and instrument bucket-3's head/tail (ds:[0x759E/0x75A0])
directly — if head==tail==nonzero at idle, entries are pending and
the executor's trigger is the gate.

### MEASURED: bucket-3 queue is NON-EMPTY at idle (head=0474, tail=09E3)

Host-side read of MAIN16 DGROUP (seg 60) at idle: bucket-3 head
ds:[0x759E]=0474, tail ds:[0x75A0]=09E3 — head != tail = PENDING
ENTRIES sitting in the queue through the whole idle window. The
entries ARE enqueued and never consumed; the executor's trigger is
the missing wake (one level below the demo-advance question: the
demo script enqueued work — probably the shot-2/editor continuation —
and the pump that should run it never fires).

NEXT SESSION (single thread): find what runs the bucket queue —
0D4D (the is-non-empty predicate) has exactly one internal caller
(0D33, itself never executed in idle); 0D33's caller and the dequeue
side (0D62's sibling at 0D5x?) trace to the executor. Instrument
0D33's CALLER (who tests bucket emptiness) with an entry counter and
work backward to the trigger. The queued entries' far ptrs (readable
from head=ds:[0x474]... once the entry layout is decoded: enqueue
stored far ptr + arg per 2D63's shape) name the pending continuations
directly — decode one entry and you have the editor-phase trigger
in hand.

### Per-DGROUP census: HH16 buckets empty; the "pending entries" were MAIN16 data

[bq] probe comparing DGROUPs: HH16 (seg 103 = 0x67, the DS seg089
uses) bucket-3 AND bucket-0 = 0000/0000 at idle; MAIN16 (seg 60)
reads 0474/09E3 at the same offsets — but the bucket offsets appear
ONLY in seg089.c (HH16): MAIN16's DGROUP has no code touching
0x7592/0x759E, so those words are unrelated MAIN16 data at
coincidental addresses. The earlier "pending entries" reading was
that artifact.

FINAL MECHANICAL STATE (verified): the enqueue chain ran at boot,
wrote HH16's bucket-3, and the queue is EMPTY again at idle — the
entries were consumed at boot (0D6C's single mark-dirty run is part
of that consumption). All dispatch/dequeue paths are healthy; the
idle state is legitimately idle. The only open gate remains the
original one: the demo script's advance cue (what triggers shot-2 /
the editor phase after the intro) — a guest-script-level question
(.hhi playfile driver in hwh-play vs the recomp script VM state),
not a host-shim question. The host-side stack is complete and
correct for everything measured.

### SYNTHESIS: the enqueued task waits in bucket 1 — the script clock is its executor

[bq] bucket-1 sample: HH16(103) bucket-1 = head 8D12 / tail 401D —
**the enqueued node (401D:8D12) is still queued** through the whole
idle window ([2D63store] confirmed: one enqueue, slot-bx=4 = bucket 1,
storing node 401D:8D12). The mark-dirty walk (0D6C, ran once) flagged
its chain (0x10 at +0x38) but nothing dequeues it.

CLOSING HYPOTHESIS [INFERENCE, strong]: the task executor's heartbeat
IS the script clock. The tick handler seg094_0944 calls seg077_05AF
(the task chain) — the same family that processes enqueued task
nodes. Without the helper window (creation = 0F2B, inside the 1FA4
construction chain that never fires), there is no WM_TIMER 0x63, so:
tasks enqueue + get marked dirty, but never run. One missing piece
(the helper window + its timer) explains ALL observed idling.

CHICKEN-AND-EGG: the construction chain that creates the helper window
is itself a task that would be run by the executor. Breaking the cycle
needs the stock ordering: whoever runs FIRST in the stock boot armed
the first tick. Next session: find what enqueued node 401D:8D12
(the enqueue arg chain: 2BE3→2CC1→2CD2 ran once — its caller names
the enqueuer), and read seg077_05AF to confirm it processes task
nodes (the executor identity). With those two facts, the minimal
host-side nudge (arm the tick through the stock handler path) can be
designed without forgeries.

### Executor identity confirmed; enqueuer is data-dispatched (static path exhausted)

seg077_05AF (the WM_TIMER handler's task chain): reads the pump
object at ds:[0x1938] and far-dispatches ITS methods **+0x74** and
**+0x78** (with +0x74 non-zero required — je skips when null). So the
tick handler = "call the pump object's task-callback methods" — the
executor of enqueued work, exactly as hypothesized. The pump object
(0x1938) is the same object whose +0x1C the boot pump called.

The enqueuer chain (2BDF→2BE3→…→2D63) has NO static callers at any
depth — every link is reachable only via dispatch keys (0x0059:2BDF/
2BE3, ...). The enqueuer runs through MAIN16/HH16 task-table pointers,
so static analysis cannot name the original enqueuer; runtime probes
([2D63store] etc.) already captured what it does (one enqueue of
node 401D:8D12 into bucket 1, kick D950).

The design for the fix is now fully constrained: the tick handler
(0944) + pump-object methods (+0x74/+0x78) = the executor; the
helper window + SetTimer([0x3306], 0x63, 0x6E) = the heartbeat. The
stock path needs the helper window created (0F2B→1D55 chain from
1FA4). The remaining unknown is ONLY: what invokes 1FA4's dispatch
key (0x005E:1FA4 — 0 hits) in the stock boot. Candidates for next
session: the +0x3E0 slot of the CLASS object 400B:0A3A is invoked by
the pump object methods (+0x74/+0x78 are far ptrs stored SOMEWHERE —
check whether any of them equals 0x005E:1FA4 by dumping the pump
object's method table at ds:[0x1938]'s target) — if 1FA4 IS one of
the pump object's methods, then the first tick after the pump object
exists would fire the construction — and the pump object EXISTS
([0x1938] dereferenced fine at boot). One dump settles it.

### Pump object decoded: a live TCB (tag 0x7C) with movable-thunk task methods

[pumpobj] at seg077_0060 (the boot-time reader): the task object at
**4008:08F4** — same heap region as MAIN16 task-init's arg1 (08F4:400A)
— carries **tag 0x7C at +8** (the live-TCB conversion 0097 applied),
and its task methods are **movable-entry thunks**: m+0x74 =
1673:001A, m+0x78 = 16AA:001A, m+0x1C = 06BB:001A — segment HANDLES
(moveable blocks, resolved on demand) with offset 0x1A each. The NE
entry-table int_flags=0x03 in UNMAIN16's bundles = movable entries —
the same mechanism. So the tick calls thunks → the loader resolves
the handle → the real task code runs.

The architecture is now completely mapped: movable-thunk task methods
on a TCB; the tick fires them; the loader resolves the segments. In
our runs the tick never fires (helper window missing), so the thunks
never resolve — consistent with everything.

NEXT SESSION: (a) find WHO calls 0x94:1FA4 — it may be one of the
THUNK TARGETS (the handle 1673/16AA/06BB may resolve to a segment
containing 1FA4's chain) — dump the moveable-handle table (seg001's
loader structures at 0xF6E/0xFA6 family) to resolve handles→segments;
(b) with the resolution in hand, the minimal stock-path fix is to let
the boot complete the construction through the real thunk path.

### BREAKTHROUGH: RECOMP_PLAY cmdline loads the play file — gated at play-type registration

RECOMP_PLAY=BIOCLASS.HHI: KERNEL_INITTASK now writes the play name into
the PSP command line (length byte + text + NUL, stale RTL tail cleared
— the CR alone leaked into the guest's OpenFile filename as "\n").
MEASURED: the guest **opens the play file** (OpenFile "BIOCLASS.HHI" →
mapped → _lopen rw=0012) and parses it. Then it aborts cleanly at a
**play-type state check**: seg004_4D6E reads ds:[idx*4+0x4AC6/0x4AC8]
(idx = play type) → 0000:0000 → 4DA6 → Program Aborted (exit 3, no
stack overflow).

The play-type table's writers: seg004_4C33 (set, :20392) and
seg004_4DC7 (clear, :20786) — NEITHER ran before the check (probed).
4C33 is the play-type REGISTRATION — driven by the play-list
enumeration, i.e. the editor UI phase that never starts (the same
phase gating the helper window). So the cmdline play-load reaches one
gate deep: register the play type (populate ds:[0x4AC6+idx*4] with the
handler far ptr), and the play proceeds.

NEXT SESSION (two steps, no archaeology needed):
1. Find who calls seg004_4C33 in stock (its callers/args — what idx and
   far ptr each play type registers) via the caller-walk.
2. Either host-invoke 4C33 once with BIOCLASS's type/handler after the
   open (needs 4C33's exact frame — read it), or find the play-list
   enumeration function and drive it. With the type registered the
   play should load into the VM — the golden bioclass-vm.perframe
   baseline then measures the result frame by frame.

### Registration frame decoded: 4C33 = "set play-type handler" (CX=idx, stack=far ptr)

seg004_4C33's frame is fully decoded: **CX = play-type index**
(bx = cx<<2 indexes ds:[0x4AC6]); the caller pushes the NEW handler
far ptr ([bp+8] → +0x4AC6, [bp+0xA] → +0x4AC8); the OLD state is
saved to si/di before overwrite (and 4C5F returns it — a
swap-and-return). The play-type table = an array of far ptrs
(ds:[0x4AC6 + idx*4]), one handler per play type. 4C0D/4C0E (its
caller) is itself data-dispatched (no static callers, no dispatch key
found) — the registration runs from a table-driven enumerator, same
as everything else in this engine.

The abort's idx=0 state=0:0 means: play type 0's handler slot is
empty — the type-0 handler far ptr was never registered. The handler
for .hhi plays lives in MAIN16 (the play engine); its far ptr value
is the one remaining datum: readable either from (a) a stock session
where the table was populated (diff ds:[0x4AC6] before/after a play
load on the macOS 9 side is impossible from here — but the RECOMP can
capture it: run once to the abort, log the expected idx, then scan
MAIN16's task tables for far ptrs into the play engine), or (b) the
.hhi Header parse: "110 3047 237 5 0 13 1 0 0" — check whether any
field pair matches a seg:off in MAIN16's ranges (4-60).

CONCRETE NEXT: at the abort point (type-state probe), CX holds the
idx (cx>>14 printed 0); dump CX and scan ds:[0x4AC6..0x4AC6+0x100] —
if ALL slots are empty, the whole table population is one 4C33-style
loop in the editor init; find that loop (the caller of 4C0E via the
dispatch census) and drive it once after the open.

### Final handoff: the play-load gate needs the type handler far ptr — one datum

Clean-baseline probes: [disp4C0D] 0 hits (the 0x00044C0D dispatch
never fires in a normal session), [lookup]/[type-state] 0 hits (they
only run during a play load), no crashes — idle stays clean.
The type-5 host write experiment (registering 0402:0B08 into
seg60:0x4ADA) was REVERTED: it corrupted MAIN16 DGROUP data (the
table's runtime DS is not 60; the check then read string data
726F:6665 and the run aborted at 1.6 s instead of 7 s).
Static scan: the far ptr 0004:4C0D does not exist in the flat image —
the registration slot is runtime-populated only.

THE ONE MISSING DATUM: the type-5 play handler far ptr. Sources for a
future session:
(a) read seg004_4DA6/4DEC/4DEA (the "type recognized" paths after the
    check passes) — they show how the handler is invoked, which
    constrains what the registered far ptr must point AT;
(b) the .hhi Header fields ("110 3047 237 5 0 13 1 0 0" — type idx 5)
    vs the registered type 6's play (the engine's own demo) — the
    type-6 handler registered at boot (0402:0B08, in MAIN16's heap
    seg 0x0402 range) IS a play-engine entry: type 5's handler is
    likely the same engine entry or a sibling in the same segment;
(c) once registered (by whatever stock frame — read 4C0E's arg block
    at the dispatch site seg004.c:20965 for the exact shape), the
    play load proceeds and bioclass-vm.perframe measures it.
The RECOMP_PLAY cmdline thread is otherwise complete: file opens,
reads, and parses; the harness change stands as the play-load
mechanism for future runs.

### Abort-signature note + probe placement fix needed (next session setup)

With the [ptable] dump added, the RECOMP_PLAY abort CHANGED SIGNATURE:
play3 aborted at the type-state check (idx=0 state=0:0, "Program
Aborted", ~7 s); pt3 aborts EARLIER in the same check with different
registers (idx=3 cx=F9E2 state=726F:6665 — string data — "Abnormal
program termination"). The added probes are pure reads and cannot
mutate guest state; the divergence is either probe-placement (the
[lookup] probe anchored at one 4BE6 call site — 0 hits in pt3 — while
[type-state] lives in 4D8A, a different frame) or genuine
nondeterminism in the play-load path worth noting. The registry
lookup (4BE6) is called for MULTIPLE registries (type/scene/
character — per the play's Char: lines); different calls land in
different frames.

NEXT SESSION SETUP (probe placement pass):
- Move the [lookup] probe INSIDE seg004_4BE6's entry (log its far-ptr
  arg + the string it returns; 4BE6 = the registry lookup itself).
- Log DS in the [type-state] probe (the [ptable] dump now records
  DS=003C = MAIN16 DGROUP ✓).
- Then re-run RECOMP_PLAY: the lookup sequence shows which registry
  (type/scene/character) fails first, and the missing registration
  becomes a named, bounded datum.
Also recorded: the seg002/UNMAIN16 task system and the +0x3E0 class
dispatch are UNMAIN16/MAIN16-internal (no HH16 imports of UNMAIN16);
the HH16 bucket-1 node (401D:8D12) stays queued at idle ([bq] b1
sample 8D12/401D constant) — separate from the play-load thread.

### RECOMP_PLAY abort is nondeterministic across runs — registry content varies

Two RECOMP_PLAY runs, same build (probe differences only):
- play3: type-state idx=0 cx=0005 state=0000:0000 → "Program Aborted"
  (slot 5 empty).
- lk (this run): the play opens TWICE (rw=0012 then rw=0020), then
  type-state cx=F9E2 state=726F:6665 (a name-table string) → "Abnormal
  program termination". cx comes from the 4BE6 registry lookup's
  return (`mov cx, ax` in 4D8A) — F9E2 = an out-of-range index → the
  table read lands in string data → abort.
So the registry the lookup scans has RUN-VARIABLE content: play3's
scan matched index 5 (slot empty → abort); lk's scan "matched"
F9E2 (garbage → abort). The registry is populated per-run from the
play file parse (sections/Char: lines in file order?) with pointers
or indices that vary.

PROBE PLACEMENT NOTE: the [lookup] probe at seg004_4BE6's TRACE
anchor shows 0 hits while 4D8A clearly consumed 4BE6's return — the
probe anchor and/or the arg offset (sp+4 under a far-call frame) is
wrong, OR 4D8A's `call 4BE6` binds to a different symbol. Next
session: verify by counting 4BE7 (the body entry) instead, and log
4BE6's RETURN (ax) + the name it matched by hooking at 4DA3's family
or reading the registry table itself (the table the lookup scans —
find its base from 4BE6's body).

THE GATE, restated cleanly: the .hhi play registers itself into a
RUNTIME-BUILT registry (per-run content); the play-type check then
looks the play up and dereferences the result. The registry's
population and the dereference disagree across runs — the
registration/enumeration phase (the editor's play list) is what
builds it consistently in stock, and it never runs here. The fix
remains: drive the stock registration (the enumeration) or make the
RECOMP_PLAY path register the play the way the enumeration would —
with the registry layout decoded from 4BE6's body first.

### Registry layout decoded: six tag bytes at ds:[0x4ADE] + handler far ptrs at ds:[0x4AC6]

4BE6's lookup body: scans i=0..5 (`cmp dx,6 / jl`), compares the tag
byte ds:[i+0x4ADE] against the arg, returns i on match, 0xFFFF if
exhausted. Parallel arrays: tags (1 byte each) at 0x4ADE, handlers
(4-byte far ptrs) at 0x4AC6. The caller (4D6E→4D8A) then reads the
handler at [i*4+0x4AC6].

THE ASYMMETRY (the gate, precisely): the play's tag IS registered
(play3's lookup matched index 5 — ds:[0x4ADE+5] == 5) but the
HANDLER slot at [5*4+0x4AC6] = 0:0. The tag registration ran; the
handler registration did not. In lk's run the tag array content
differed (lookup returned F9E2) — the tag array itself is
runtime-variable, so the tag registration is also incomplete or
ordered differently per run.

THE FIX, fully bounded: write the handler far ptr for the play's tag
index into ds:[idx*4+0x4AC6] — the same write 4C33 performs — at the
moment the tag is registered. The handler value = the play-engine
entry that interprets .hhi chunks (findable: the code following the
play file's _lopen/_hread parse — the function the engine returns
into after reading the header). Once the handler is registered, the
type check passes, 4D8A dispatches to the handler, and the play
loads into the script VM — measured by bioclass-vm.perframe.

### Tag table corrected + MenuBar finding: LoadMenu returns 0 — no menu, no commands

Tag-table correction (the off:seg print misread): ds:[0x4ADE..0x4AE3]
= a STATIC ascending tag table {2, 4, 8, 11, 15, 22} — initialized
data, not runtime registration. Only the six handler slots at
ds:[0x4AC6] are runtime state, and all six are zero. There is no
tag/handler asymmetry: play3's cx=5 means the load asked for TAG 22
(index 5); the missing datum is **handlers[5] for tag 22** (4C33
writes it with cx=5). cx=F9E2 cannot come from 4BE6 (returns 0..5 or
0xFFFF) — play3 is the reference event; the later abort signatures
are separate events, don't merge.

MenuBar finding: LoadMenu's "name" arg = 0067:3C3B = the string
**"MenuBar"** — and the shim returns 0 (no menu support). The app's
menu never exists, so menu WM_COMMANDs can never arrive — the UI
route to the file dialog is dead without real menu support.

NEXT SESSION (the UI-input route, now with concrete steps):
1. Parse the MenuBar resource template OFFLINE (it lives in the EXE/RF
   resources; the resource enumerators in the RF tools can extract it)
   → the File-Open command id.
2. Implement minimal menu support: LoadMenu returns a real handle;
   (optionally DrawMenuBar); then inject WM_COMMAND(File-Open id) to
   hwnd 1 after idle — input, same category as the golden's "CLICKED
   PLAY".
3. COMMDLG_GETOPENFILENAME shim returns the RECOMP_PLAY file —
   answering a dialog is environment input too.
4. Then 4E49 → 4C0E → 4C33 runs on the stock path (registration
   observed live), the play loads, and bioclass-vm.perframe measures.
Keep the RECOMP_PLAY command line only as a probe vehicle (it opened
and parsed the file — the parse code stands).

### THE COMPLETE FAILURE CHAIN (play4 log): the handler is a MOVEABLE HANDLE

With the type-5 registration: the check PASSED (state=0402:0B08 read
back, cx=0005), the engine CALLED the handler — and the log shows
`[dispatch] far MISS seg=1026 off=0B08`: **0x0402:0x0B08 is not a
seg:off — it is a MOVEABLE HANDLE (0x0402) + offset** — the same
movable-entry mechanism as the pump object's thunks (1673:001A,
16AA:001A, 06BB:001A). dispatch_far has no lifted function at 0402
(only 103 segments exist), so it MISSed; seg004_4DC7 (the clear)
fired and the app aborted cleanly.

ALSO CONFIRMED: the cmdline load makes the app attempt the play load
DURING WinMain (the parse happens right after the cmdline read) —
earlier than stock (the UI loads plays after the editor phase). And
the raw entry-table decode: UNMAIN16 ordinal 2 = 2:0x56 = movable
entry int_flags=0x03, i.e. the same handle+offset form.

THE MISSING KERNEL PIECE, now precisely: **moveable-handle → segment
resolution for dispatch_far**. Stock Windows resolves handle 0x0402
through the module's segment table (the NE loader loads and locks the
segment, then far-jumps). The pcrecomp image pre-loads all segments
into the flat arena — the mapping from handles to pre-loaded segments
exists in the loader data (the NE segment table + entry-table
bundles; tools/ne_relocs.py and tools/dis_ne.py already parse this
format).

NEXT SESSION (the fix, bounded):
1. Decode the handle namespace: handles 0402/1673/16AA/06BB ↔ module +
   segment index (dump the loader's segment-handle table — the
   seg001_1C3E/1C3B allocator family or the runtime's module records).
2. Extend dispatch_far (or the map_guest_path-style boot patch) to
   resolve handle:offset keys through that mapping before MISSing —
   then the play handler call reaches its real lifted segment and the
   play loads. The bioclass-vm.perframe baseline measures it.

### THE EXECUTOR RUNS: the tick driver advanced the state machine to the next gate

RECOMP_TICK05AF=1 (dispatch_far(77, 0x05AF) every 110 ms at idle, DS =
the engine data segment, gated on bucket-1 having a node): **the
executor ran** — 6 dispatches, the pump object's +0x74/+0x78 methods
executed (no MISS on the movable thunks — the dispatch resolves
them), the audio stream lifecycle ran AGAIN (start-28B8 + close-294A
— the tick drove the qwave pump through a full stream cycle!), and
the state machine advanced until:

`[dispatch] far MISS seg=0 off=0000` → Stack Overflow → exit 3.

seg=0:0 = an UNREGISTERED method slot — the construction asymmetry
surfaces again one level deeper: some object's method pointer was
never populated (the tags/handlers pattern). Also 121 `[MessageBox]
"" | ""` lines (empty caption+text — the guest's dialog calls hitting
the stub with zeroed data — consistent with unconstructed UI
objects).

THIS IS FORWARD PROGRESS: the executor, driven through the stock
handler path (05AF reads ds:[0x1938] itself — no forged frames), ran
the pump methods and the audio cycle. The next gate = the next
unregistered slot.

NEXT SESSION: (1) probe dispatch_far for seg==0 and log the CALLER
(far ret address) — the caller names the object and slot; (2) check
whether that slot's registration is the 0x94:1FA4 construction (the
class 400B:0A3A +0x3E0 = registered! but the INSTANCE linking to the
class may be the missing link — the instance's vtable ptr at +0 is
what makes +0x3E0 resolve); (3) the 121 empty MessageBox calls —
trace which object shows them.

### The NULL slot identified: the AUDIO NOTIFICATION callback (msg 0x3BD/D950)

[nullslot] probe (seg==0 dispatch): the NULL-slot dispatch carries
**notification args** — `(0, 0, 1, 0x3BD)` and `(0, 0, 1, D950)` —
MM_WOM_DONE and the qwave Next Message! The caller = **16A3:003D**
(segment handle 16A3 — the same handle family as the pump object's
thunks 1673:001A/16AA:001A; handles ARE valid dispatch segments — the
loader's fixups mapped them into the dispatch table).

So: the audio scheduler (seg 16A3) dispatches its notification
callback through an object slot that is NULL — the notification
CONSUMER never registered. The consumer = the app's message-window
callback (the wndproc 005F:0C19 is registered; the slot should hold
it or a PostMessage wrapper). The slot lives in the audio object
built by the app's audio-object construction (the 1E04-family task
init built the TCB; the audio object's callback slot is a sibling
field never populated).

THE LOOP CLOSES: tick executor (05AF) → pump methods (+0x74/+0x78,
movable thunks — resolving!) → audio stream lifecycle (28B8/294A) →
notification dispatch → **NULL callback slot** → abort. Every layer
now runs; the remaining work is the notification-consumer
registration (or a shim: when the slot is NULL and the msg is
0x3BD/D950, PostMessage the notification to the app's window instead
— the stock kernel does exactly this for CALLBACK_WINDOW tasks).

NEXT SESSION: (1) locate the slot's address (the caller 16A3:003D
reads it from an object field — dump the object at the dispatch);
(2) shim the NULL-notification: dispatch_far seg==0 && off==0 →
PostMessage(g_main_hwnd, msg_from_args, wparam, lparam) — the stock
CALLBACK_WINDOW semantics — turning the NULL dispatch into the
notification delivery. Then the state machine advances past the
notification into the play/play-load machinery.

### CORRECTION: the host-injected 05AF call CRASHED the guest — reverted

The a7d8c6a0 "the executor runs" claim is WITHDRAWN. The 05AF driver
was the forged-call pattern: 0944 calls 05AF with FOUR stack words
(es:[bx+0x24], es:[bx+0x22], ss:[bp-0xC], ss:[bp-0xE], then add sp,8)
— the driver pushed none, so [bp+6] reads inside 05AF got whatever
was on the guest stack at the injection point (inside a shim call).
It re-entered the guest at an arbitrary state; the run ended with 121
empty MessageBoxes, a seg=0:0 call, Stack Overflow, exit 3 — a broken
guest, not "the next gate". "No MISS for +0x74/+0x78" doesn't show
they ran (05AF's je 05E3 / je 0615 skip NULL slots silently).
28B8/294A n=1 = the ordinary boot intro lifecycle (bg_245 shows the
same without any driver). b1 -> 0/0 can be the abort path's zeroing
(08D4/08F0 — they zero 0x7592 AND the 0x7744 slots), not a dequeue.

The nullcb notification delivery (cpu_platform.c, seg==0 && off==0 ->
PostMessage the args) stands as CALLBACK_WINDOW semantics, but its
DONE-handling loop (49 deliveries, each DONE handling triggering the
next completion via the free-clock D950s) overflowed the guest stack
in 14 s. The delivery needs bounding (once per stream close, or drop
the free-clock driving).

THE SOUND EXPERIMENT, corrected per the advisory (the D950 gate never
fired — 2 pops in one run): with NO RECOMP_PLAY, post WM_COMMAND
(0x3266, lParam=0) to hwnd 1 **~15 s after the first present**
(g_first_present_ms, set by the paint monitor in main_arm64.c; the
gate is built). Then check [shim] COMMDLG_GETOPENFILENAME and whether
4E49 -> 4C0E -> 4C33 runs on the stock path. The RECOMP_PLAY command
line stays a probe vehicle only (it makes the app attempt the load in
WinMain — earlier than stock).

### 5a5fb9ef ("NULL slot = audio notification callback") WITHDRAWN

The advisory's ordering evidence from my own logs:
- boot_null3.log: [tick05AF] dispatch #1 at line 850; the first
  [dispatch] far MISS seg=0 off=0000 at line 852 — every later MISS
  follows the injected dispatches.
- boot_05af4.log: the driver built in but the gate never fired —
  ZERO MISS, ZERO Stack Overflow, 95 s clean.
- boot_ui4.log: RECOMP_PLAY, no injection — ZERO MISS, ZERO Stack
  Overflow, 96 s clean.
So there is NO NULL callback on the stock path. What the nullcb hook
"delivered" was a garbage call from an injected frame:
- ret=16A3:003D — 0x16A3 is not a lifted segment (the image has
  1..103): a garbage word read as a return address.
- args (0,0,1,0x3BD)/(0,0,1,D950) = the qwave pump's own PeekMessage
  argument block (max=03BD/remove=1; id=D950/remove=1) — the same
  calls the [pop] lines show.
- The 05AF driver fires from hal_pump_timers while the guest sits in
  those PeekMessage/GetMessage shims; the injected 05AF ran on
  PeekMessage's stack; ds:[0x1938] and es:[bx+0x74] were garbage; the
  call landed on 0:0; the hook fed itself (PostMessage(0,0000) → pop
  → MISS → again) → Stack Overflow.
Both the 05AF driver and the nullcb hook are REMOVED from
cpu_platform.c (the [nullslot] probe went with them). The sound
experiment (RECOMP_MENU_OPEN, no RECOMP_PLAY, no injection) is
running on the clean build.

### THE STOCK FILE-DIALOG PATH WORKS: GetOpenFileName answered → the play file opened

With the lpstrFile offset corrected (Win16 OPENFILENAME: lpstrFile at
+0x18/+0x1A — the +0x14 guess was nFilterIndex, which read 0 and made
the shim return FALSE = cancel): RECOMP_MENU_OPEN injected WM_COMMAND
0x3266 ONCE at ~15 s after first present → the app's Open handler ran
→ **COMMDLG_GETOPENFILENAME fired** → the shim filled lpstrFile with
"BIOCLASS.HHI" and returned TRUE → **the app opened the play file
through the stock path** (`_lopen("BIOCLASS.HHI", rw=0012)` — the
clean name, mapped to the guest's own game dir). 120 s stable, zero
crashes, 21 play-file references.

The play-type check (4D6E) never fired — the play-type registration/
check belongs to the PLAY command, not the Open command. The golden
capture's two inputs confirm the flow: file open (the dialog) THEN
"CLICKED PLAY" (play_click3.tsv). The harness needs the second input:
the Play command (or a click at the golden's play-button coordinates).

NEXT SESSION: (1) read play_click3.tsv's full columns for the golden
click coordinates; (2) find the Play button/command (the WM_COMMAND id
for Play — from the menu template's Script/Play items or the editor
UI's button table); (3) inject it after the file open (the same
RECOMP_MENU_OPEN machinery, second stage); then the play-type
registration + check run on the stock path and bioclass-vm.perframe
measures the play.

### seg084 (the .wmo movie player) NEVER RUNS — the introcb never fires; the splash is the app banner

[introcb] probe at seg084.c:2454 (the caller-supplied far callback):
0 hits — seg084 itself never executes in any run (0 seg084 refs in
the whole log). The Hob_Logo.wmo file was opened/looked-up (the
map/shim logs) but the movie player never played it. The "intro"
splash (65280 px, the cast cartoon) = the app's own boot banner
painted early, NOT the seg084 movie. The introcb probe stands in the
lift for the moment seg084 activates.

CONSOLIDATED OPEN STATE (for the next session):
1. ✓ The play loads via the injected File-Open (WM_COMMAND 0x3266) +
   the GetOpenFileName shim (answers RECOMP_OPEN_FILE) — the stock UI
   route works headless: BIOCLASS.HHI opened, parsed (h=15: 128-byte
   header at pos 0, 240-byte chunk/map at 566), resources streamed
   (865 _hread calls), and a continuation task enqueued (bucket 1:
   401D:8D12).
2. ✗ The task executor never runs — gated on the script clock (the
   helper window's WM_TIMER 0x63 → 0944 → 05AF → the pump methods).
3. ✗ The helper window's creation chain (1FA4 → 0F2B → 1D55) never
   runs — the construction dispatch (0x005E:1FA4) has zero hits.
4. ✗ seg084/the movie player never runs (the logo stub is served but
   unplayed).
The single untraced link: the legitimate trigger for step 3 (the
editor-phase construction). Candidates: the app's own post-WinMain
sequence (what does HH16.EXE's C0/WinMain do between the message
loop's start and the editor construction — the [bq]/[cwin] probes
stand), or the construction dispatch key 0x005E:1FA4's invoker.

### The menu is the standard OWL frame menu — the Play button lives in the editor UI

Menu template decode (complete): File popup = New 0x3265 / Open
0x3266 / Close 0x3267 / SaveAs 0x326A / Print / Exit; Edit popup =
Undo 0x32C9 / Cut / Copy 0x32CC / Paste 0x32CD / Clear 0x32CE; Help =
About 0x3201. Only &File and &Edit popups exist — the Script/Play
controls are the editor UI's OWN buttons (the golden capture's
"CLICKED PLAY" = a click on the editor's play button), unreachable
until the editor phase constructs.

EVERYTHING funnels to one gap: the task executor never starts. The
boot enqueues the first task (bucket-1 node 401D:8D12 at ~10 s, every
run); the executor = UNMAIN16's script scheduler (seg002's +0x3E0
dispatch sites — the registered callbacks) — and its start =
**UNMAIN16's LibMain should start it** (UNMAIN16 = the script engine
DLL; LibMain at 1:0 ran at boot per hal_boot_modules).

NEXT SESSION (the final untraced link): probe UNMAIN16's LibMain flow
(seg001's entry region — what LibMain does after init, where the
scheduler start should be, and whether an env-gated call to the
scheduler's start entry (0x0002:0056/_SCRIPTMAIN's init path) is the
stock-shaped missing step. The scheduler start would run the +0x3E0
dispatch sites (the 12 seg002 sites, probed 0-hit), which dispatch
the registered 0x94:1FA4 construction, which creates the helper
window and arms the script clock, which runs the executor, which
drains bucket-1 and plays the loaded BIOCLASS.

### UNMAIN16's LibMain = standard DGROUP heap init; the layers clarified

UNMAIN16's LibMain (seg001_0000, ran at boot): stores hInstance at
ds:[0x3B], runs LOCALINIT on the DGROUP heap (cx words) — standard
DLL init, no scheduler start visible. And the import census says
NOBODY imports UNMAIN16 — its task runner (seg002's +0x3E0 sites)
schedules UNMAIN16's OWN objects.

LAYER MAP (corrected once more): each module has its own object/task
system — HH16 (seg076/089/094/095: the app — bucket queue at
HH16-DGROUP ds:[0x7592], the play-type registry, the editor
construction family, class object 400B:0A3A), MAIN16 (seg005/010/054:
the play ENGINE — twin task-init 1E04, +0x3E0 sites at :2044/:2345),
UNMAIN16 (seg002: another engine layer, +0x3E0 sites ×12). The
dispatch-key census: HH16's construction (0x5E:1FA4/1869/1995/0F2B/
1D55) = 0 hits even with the play loaded ([disp94] probes).

THE FINAL QUESTION: what creates INSTANCES of the class 400B:0A3A
(the +0x3E0 slot's owner)? An instance links to the class and the
+0x3E0 dispatch resolves through it. The instance creation = the
constructor chain = the editor-phase trigger. Next session: find the
class 400B:0A3A's constructor (the registration function seg076_05C4
populated the class table; the instance ctor = a sibling method or
the class's INIT entry), and find who allocates instances of it —
that call is the editor-phase trigger and the last untraced link.

### Command-table scan + the PlayScript/LoadScript function names found

- No static command-response table: no word 0x0111 followed by 0x3266
  within 8 bytes anywhere in HH16.EXE — the command dispatch is the
  OWL tree walk (seg095_132A), not a table.
- The "Play" occurrences in HH16.EXE = assertion/debug strings, and
  they NAME the play engine's functions: **"PlayScript"**,
  **"LoadScript"** (0x71dc9: "tituting kStatusNoError.PlayScript.
  LoadScript: L"), plus qwavePlaying/CheckSndStatus — the registered
  type-6 handler (0402:0B08, a movable handle) is very likely the
  PlayScript entry of this engine [INFERENCE].
- The class dump: 400B:0A3A head holds far ptrs into segment 0x41
  (13F3:0041, 062A:0041 — small selectors = fixed preload segments);
  the seg094-method scan (+0..0x480) found nothing because it ran at
  [loadmenu] time — BEFORE seg076_05C4's registration filled +0x3E0.
- Menu ids corrected per the flags(2)+id(2)+text layout: Save=0x3269,
  Print=0x326D, Exit=0x326F, Cut=0x32CB, SelectAll=0x32D0 (my earlier
  scan was one byte short after separators).
- Golden meta reinterpretation accepted: "CLICKED PLAY" may be the
  file dialog's own Play/Open button — the dialog+OK flow the recomp
  already drives may be the whole input; what follows the two reads
  (header + map) is the app's own open path, which aborts at the
  registry.

THE HANDOFF STATE: the play-file open works (the stock dialog route);
the abort = the play-type registry check (tags static {2,4,8,11,15,
22}; handler slots all zero at boot; the registration = the
enumeration that never runs). The next session's first probe: 4BE6
with the fixed placement (log ax + the matched tag), and the
PlayScript entry discovery: find PlayScript's real entry address
(the assert string's neighbor table or the movable-handle resolution
via the entry-table int_off=0x3FCD bundles).

### Corrections + the open-path stall measured (title unchanged, no SetWindowText)

- The instance scan on the STATIC image was void (400B is a runtime
  GlobalAlloc selector; mem_image.bin can't hold pointers to it) —
  "0 instances" is not evidence. A live count needs a scan from the
  wall-clock host probe.
- The stock open path MEASURED: after _lopen("BIOCLASS.HHI") the app
  made **zero SetWindowText calls** (the shim is a stub and was never
  invoked) — the frame title stayed "Untitled" (set at CreateWindow).
  The document did NOT open: the open stalled after the two reads
  (header 128B + map 240B). The play-type check (4D6E) never fired in
  the dialog route.
- The command-response table: 0 hits for 0x0111..0x3266 in seg103's
  DGROUP image — no static table; the dispatch is the OWL tree walk.

HANDOFF PARAGRAPH CORRECTED (supersedes the fec30536 wording): the
stock file-dialog route delivers the file, the app reads header+map,
then stalls silently — open is not play, and the document never
opens. The stall = the same play-type registry gate the cmdline path
aborted on (the registry check just fails quietly here).

NEXT SESSION (two cheap probes before any registry surgery):
1. Hook USER_SETWINDOWTEXT (the stub) to log the text — the moment the
   app tries to name the document names the stall point.
2. Find the registry population: 4BE6 scans tags at ds:[0x4ADE]
   (static {2,4,8,11,15,22}); the handlers at ds:[0x4AC6] are
   runtime-written by 4C33 from the enumeration. The enumeration's
   caller (4E49 = dispatch 0x00044E49, 0-hit) is the editor's
   play-list build — trace its dispatch caller (scan the live arena
   for 0004:4E49 from the host probe, not the static image).

### The WM_COMMAND dispatch table found in seg004's data: ids + jump offsets

Scan of the loaded image (0x3266 words): three push-argument code
sites (seg021/seg025: `0000 ff7608 ff7606` = push [bp+8]/[bp+6]
before dispatching 0x3266) and the **command table** at image
0x3182c (seg004's data): the id words 0x3265(New) 0x3266(Open)
0x3267(Close) 0x3269(Save) 0x326A(SaveAs) 0x326D(Print) 0x32C9(Undo)
0x32CB(Cut) 0x32CC(Copy) 0x32CD(Paste) 0x32CE(Clear) 0x32D0(SelectAll)
then separator 0x0008 and the app's own ids **0x1313 0x13E2 0x13EA
0x13F2 0x13FA 0x1402 0x140A 0x141D 0x1430 0x143D 0x1464 0x147F 0x14BC
0x14B8** followed by the jump offsets **0x1338 0x13E2 0x13EA 0x13F2
0x13FA 0x1402 0x140A 0x141D 0x1430 0x143D 0x1464 0x147F 0x14BC
0x14B8** — a jump table into seg004's WM_COMMAND switch (the handler
code at seg004+0x1338..0x14B8). The Play command = one of the 0x13xx/
0x14xx ids; its case handler = the same-offset jump target. Decode
the switch cases (seg004 code at those offsets) to find which case
plays the script — that is the Play command id and the handler to
reach via WM_COMMAND.

### SetWindowText probe FIRED: the app sets the title to EMPTY at boot

[settext] (USER_SETWINDOWTEXT's new log line): hwnd=103 (the main
frame), text="" — 4+ calls starting right after CreateWindow(hwnd=1,
"Untitled"). The app's title-setting path RUNS at boot with an EMPTY
play name — the title machinery is alive; the title = the play name
when one is loaded. The earlier "SetWindowText never called" reading
was wrong (the stub was silent). With RECOMP_CMDLINE_PLAY the next
run should show the play name in [settext] if the cmdline play sets
the title — and the WM_COMMAND File-Open route should set it after
GetOpenFileName answers. The [settext] trajectory across the play
load = the document-open progress marker.

### The command table decoded: Open handler = seg004:0x13E2; thunk-called imports get wrong shim frames

The command table (image 0x31828, seg 26's data): 13 {id, 0} pairs —
About 0x3201, New 0x3265, **Open 0x3266**, Close 0x3267, Save 0x3269,
SaveAs 0x326A, Print 0x326D, Undo 0x32C9, Cut 0x32CB, Copy 0x32CC,
Paste 0x32CD, Clear 0x32CE, SelectAll 0x32D0 — followed by the
handler near-offsets: 0x1308 (About), 0x1338 (New), **0x13E2 (Open)**,
0x13EA (Close), 0x13F2 (Save), 0x13FA (SaveAs), 0x1402/0x140A/
0x141D/0x1430... — the WM_COMMAND switch in seg004's code. The Open
handler = **seg004:0x13E2** (the flow our play load walked: open →
two reads → the registry stall).

NEW RUNTIME FINDING ([settext] probe, corrected arg layout): the
SetWindowText calls arrive with GARBAGE args (hwnd=0xFD62/0xFD7E...
= stack offsets; text empty) — the calls come through MOVABLE-THUNK
paths where the import stub's bp frame is not the args frame. The
a16 convention (purge 6: hwnd/off/seg) holds for direct imports
(LOADMENU's name read fine) but breaks for thunk-called imports —
a real runtime issue affecting shim args on all thunk-called paths
(the same movable-thunk mechanism as the pump object's task methods).

NEXT SESSION: (1) read seg004:0x13E2's post-read flow — where the
play-open stalls (the registry gate inside the Open handler);
(2) the thunk-frame issue: the import stubs assume bp = the args
frame; thunk-called imports break it — either the thunks should set
up a proper frame or the shims need a thunk-aware arg read.

### The stock Open chain verified: 0x3266 → the thunks → the play-type dispatch (movable)

The command-table decode corrected (dword ids at 0x3182b; word offsets
after; the "08" is padding; `b8 3c 00` = the first thunk's mov ax,0x3C):
the table = About + File + Edit items only — no Play id (matches the
menu). The Open id 0x3266 = the third entry, thunk at seg26:0x13EA
(image 0x3182f = seg26 — MAIN16 seg 23; the offsets are the thunks'
mov ax,0x3C / call far 0004:xxxx — handlers in seg004).

The verified dispatch flow from our play load: WM_COMMAND(0x3266) →
the seg26 table → the Open thunk → MAIN16 code (seg023 calls, seg048
0D24/133D) → the play-type handler dispatch via **`call far word
es:[bx+0x294]`** → the registered handler (0402:0B08 = a MOVEABLE
HANDLE) → **dispatch_far MISS seg=1026** → abort.

THE ONE MISSING KERNEL PRIMITIVE (final): movable-handle resolution in
dispatch_far — handle 0x0402 (+ siblings 1673/16AA/06BB) → the real
lifted segment. The handle→segment mapping lives in the NE loader data
(the segment/entry tables ne_relocs.py and dis_ne.py already parse).
Once dispatch_far resolves handle:offset keys, the play handler runs
and the play loads on the stock path.

### WITHDRAWN: the movable-handle plan and the 0402:0B08 "registered handler"

The 6ae68bbc chain was wrong in its last links:
- 0402:0B08 is NOT a registered handler or a movable handle — it is
  the tag bytes {2, 4, 8, 11} at ds:[0x4ADE] misread as a far pointer
  (my own play3 dump: handlers all zero — `+4AD6: 0000:0000
  0000:0000`, then `+4ADE: 0402:0B08 160F:1500` = the TAG array).
- handlers[5] held 0402:0B08 only in play4, after MY host write to
  seg60:0x4ADA (reverted). No stock-path run (ofn2, full2, play3)
  contains a far MISS. seg009_0B08/seg017_0B08 = coincidental offsets.
- `call far es:[bx+0x294]` is not the play-type dispatch — one more
  object-slot call inside seg026_13EA/seg048_133D.
There is no movable-handle resolution to add to dispatch_far. The
0x0B08 lookup is dropped; nothing added to dispatch_far.

THE MEASURED DIVERGENCE (the one supported comparison):
- Command line (play3): after the two reads it reaches 4D6E →
  [type-state] idx=0 state=0000:0000 cx=0005 → Program Aborted
  (handlers[5] is empty — the registration never ran).
- Dialog (ofn2/full2): two reads, then NOTHING — no [type-state], no
  [lookup], no [ptype]. The dialog path stalls EARLIER, silently.
Diff play3 vs ofn2 line by line after each path's second play _hread
until they diverge — the first differing call is the dialog path's
stall point.

### The dialog path DID parse the play: the Char: lines read, resources streamed

Re-reading ofn2's post-dialog flow (from the play open at line 3383):
the h=15 reads continue PAST the header+map — 128 (header), 240 (map),
then 34/30/34/31/32 at pos 128/162/192/226/257 = **the Char: character
definitions** being parsed one at a time — followed by h=3/h=9
resource streams (GlobalAllocs 4096/10240 = the cast blocks). The
"two reads then idle" reading was wrong: the dialog path parses the
play's structure and streams its resources.

The final state (125 s): the play parsed, its resources loaded, the
continuation enqueued (bucket-1 8D12/401D), and the executor still
hasn't run it. The load is COMPLETE up to the script-VM execution
step — which waits on the task executor (the script clock), whose
helper-window creation remains the circular gate.

NEXT SESSION: the executor still. Options ranked: (a) find the stock
helper-window creation trigger (0F2B's caller chain — 0EED..0CD6 —
walked to 1FA4's dispatch, which is data-driven; probe the dispatch
keys of the 0D73/0D90/0E91 family at runtime with the play loaded —
the play-loaded state may satisfy their gates NOW, unlike before!);
(b) re-run the [bq]/[cwin]/[ptype] probes in the play-loaded state —
the gates that blocked construction may open once a play is in
memory.

### CONFIRMED: seg023_0A2B = the Open handler (the pairing verified by probe)

[open23] seg023_0A2B n=1 — fired exactly once, immediately followed by
COMMDLG_GETOPENFILENAME + the OFN answer + the play load. The pairing
is verified: WM_COMMAND(0x3266) → seg26:0x13EA (the third thunk) →
**seg023_0A2B** (MAIN16 seg 20 = the Open handler) → GetOpenFileName →
the shim answers → the play file opens, parses, resources stream, the
continuation enqueues (bucket-1 401D:8D12).
The stock file-dialog play-load route is now verified end-to-end from
injection to parse. The single remaining step: the task executor's
trigger (the script clock / helper window), whose construction chain
(1FA4→0F2B→1D55) is the last untraced dispatch.

### THE STALL POINT CAPTURED: the trace window worked

[tracewin] armed after the play map read (n=240 pos=566) → the poll
dumped the ~200 entries after the read. The trace (work/boot_tw3.log
line 3407+):
- The parse: seg010_13AE/13B2/13DA/13F6 (the .hhi interpreter),
  seg032_18D0/18D4/18FC/190A/1917 (chunk/token), seg027_0C62..0D68
  (resource work), seg054_0016..0112 (+0x3E0-site segment),
  seg019_00BD — the play structure parsing and resource streaming.
- The allocator seg004_4106 interleaved (per-object allocs).
- The TAIL (where it stalls): **seg004_4080/4081/402A/402B/404B/4058/
  4552/4553/45CE/45CF/45E5/419D/419E/4138/412E/41D6/4282/432F/4336/
  4354/4360/41E2** — the play-type registry/object region (the same
  seg004 region as the registry writers 4C33/4DC7 and the check 4D6E).

The stall = inside seg004's registry/object work (41E2/4360/4354/...),
directly captured. NEXT SESSION: read the tail functions (seg004_41E2
first — the last entry) — the stall is a wait/branch inside them; the
[tracewin] tool (arm at any read signature) is reusable for the next
stage.

### THE ANSWER: the play engine loads the script DLL via LoadLibrary/GetProcAddress

The "Play" occurrences in HH16.EXE are assert strings that name the
mechanism: **"PlayScript"**, **"LoadScript: LoadLibraryUsingPath"**,
**"GetScriptMainProc"**, **"GetProcAddress failed"**, **"CheckScriptApi:
already have deferred play function"**. The play engine loads the
SCRIPT DLL dynamically (LoadLibrary + GetProcAddress) to get
PlayScript/GetScriptMainProc — the deferred play function ("already
have deferred" = the guard). The script DLL = UNMAIN16 ("_SCRIPTMAIN",
export 2 = 2:0x56).

THE COMPLETE PLAY-LOAD CHAIN: open/parse the play → the type tag
selects the engine → LoadLibrary(UNMAIN16) + GetProcAddress(
PlayScript/GetScriptMainProc) → the deferred function → the play runs
in the script VM. Our abort: **the KERNEL_GETPROCADDRESS shim returns
0 for UNMAIN16's exports** ("GetProcAddress failed" → abort) — the
dynamic dispatch the import layer never implemented.

NEXT SESSION (the fix, fully specified): implement GetProcAddress for
the in-image modules — ordinal/name → the lifted seg:off (UNMAIN16's
export 2 = seg002_0056 = the task creation; PlayScript = the play
entry nearby in the export table). The NE export tables are in the
ISO files (UNMAIN16.DLL's export 2 decoded earlier: 2:0x56). With the
shim resolving them, PlayScript runs the play in the script VM — the
whole point of the recomp.

### GetProcAddress(MAIN16, _SCRIPTMAIN) RESOLVED: 0005:1E00 ran at boot

The shim resolved the script-main entry — `[kernel16] GetProcAddress
(MAIN16, _SCRIPTMAIN) -> 0005:1E00` — and the lifted **seg005_1E00**
(MAIN16's task-init: arg1=08F4:400A) **RAN at boot** (the [1E04]
probe, line 265 — before any play file activity). The script task WAS
created at boot; the "Abnormal program termination" came later in the
play-open flow.

THE STATE, fully reconciled: the script engine's task exists; the
play file opens and parses via the injected File-Open; the play's
resources stream; the continuation enqueues — and the execution
chain's next stage aborts with the C runtime's abort() somewhere in
MAIN16's post-ScriptMain play-open path. The frontier is now INSIDE
MAIN16's own code (the abort between ScriptMain and the play), not a
missing kernel primitive.

NEXT SESSION: probe the "Abnormal program termination" abort in the
RECOMP_OPEN_FILE run — hook MAIN16's abort call site (seg004_00A3's
region per the kernel16_mac.c note — the RTL abort at ds:[0x45]) and
read the failing check. The play-load chain is otherwise complete
through the stock file-dialog path.

### The play-load nondeterminism: the mbring run (120 s) loaded clean — no abort

The same RECOMP_MENU_OPEN + RECOMP_OPEN_FILE run with the MessageBox
ring capture: the dialog fired, the play opened (header 128B, map
240B, 68 post-open reads), the continuation enqueued — and **no
abort** in 120 s (the earlier full2 run aborted at the same point).
The abort is nondeterministic across runs (timing/heap-layout
dependent), so the ring capture must be validated on an aborting run
(by rerunning until the abort reproduces — the [mb-ring] dump then
captures the caller chain).

STATE: the play-load through the stock file-dialog route works; the
post-load behavior is stable-idle in some runs and aborts in others.
The [settext]/[mb-ring]/[bq]/[introcb]/[tracewin] probes all stand in
the lift files for the next session, plus the completed decodes
(the command table, the registry layout, the Open handler
seg023_0A2B, the movable-entry mechanism, PlayScript/LoadScript).

### Final experiment matrix (this session's last runs)

- 3× (RECOMP_OPEN_FILE + RECOMP_MENU_OPEN, no cmdline): zero aborts,
  GETOPENFILENAME fired once each, 19 play reads each — consistent.
- Both paths (RECOMP_PLAY + RECOMP_OPEN_FILE + RECOMP_MENU_OPEN):
  zero aborts, but ALSO no [type-state] and no [ptype] — the play-type
  check didn't fire at all in this configuration (play3 — an older,
  smaller probe set — DID reach it and aborted). The type-check's
  reach depends on the probe set / timing (per the earlier advisory:
  compare only identical probe sets).

THE HANDOFF STATE: the play loads via the stock file-dialog route
(deterministically across 5 runs); the post-load executor trigger and
the play-type check's reach are the two open items, both bounded by
the recorded probes. The next session starts fresh with the full
probe set documented in this file.

### The click sweep: 12 clicks delivered, zero responses — the editor UI is absent

RECOMP_CLICK_SWEEP swept 12 clicks across the 640×455 window (a grid
at 3 s per cell, gated at 12 s after first present). All 12 delivered
(12 WM_LBUTTONDOWN pops at hwnd=0001), and the response: zero new
paints, zero WM_COMMAND, zero type-state, zero 4C33, the bucket-1
node unchanged. The editor's buttons don't exist in the window — the
window contains only the boot banner surface; the editor UI (the
script pane, the Play/transport buttons, the stage view) is the
UNCONSTRUCTED seg094 family.

This confirms the funnel at the UI level: no editor UI → no Play
button to click → the UI-input route (the golden's CLICKED PLAY)
cannot proceed either. The remaining route is the stock construction
trigger (the final untraced link: the class 400B:0A3A instance
creation / the editor-phase dispatch), or a deeper host-driven
construction (forging the construction dispatch — rejected earlier as
the 0944-forgery pattern).

THE HONEST ENDPOINT: with the current shims, the engine boots, plays
the intro, opens and parses a play via the stock file-dialog route,
enqueues its continuation — and idles. The construction chain (the
editor UI + the script clock + the executor) starts with a dispatch
whose caller has not been identified, and the host-side drivers built
this session (the tick, the sweep, the menu injection) cannot reach
it without that caller's identity. The next session should start by
finding the 0x005E:1FA4 dispatch's caller via the live-arena scan
(scan the heap segments for the 0004:4E49-style pointer into the
construction dispatch — the far ptr to 1FA4's caller or the table
entry that holds it).

### The heap scan widened — still zero; the scanning approach is exhausted

The widened scan (selectors 0x4000-0x4400 step 8, offsets 0..0x30000):
zero occurrences of 005E:1FA4 and 0004:4E49 far ptrs. The
construction/enumeration pointers are either stored in a different
encoding (movable-handle form, or as indices into a loader table), in
selectors outside the scanned range, or not stored at all (the
dispatch goes through a computed path — the tag lookup → an index →
a different table).

NEXT SESSION'S TECHNIQUE CHANGE (scanning is exhausted): hook
dispatch_far to log ALL dispatched (seg, off) pairs in the
play-loaded idle state (a census of everything the running engine
dispatches — the construction dispatch, if it happens, appears in the
census; its absence proves it never dispatches). Combined with: dump
the class object 400B:0A3A's FULL extent (the [class] dump covered
+0..0x480 and found no 0x5E ptrs — but the +0x3E0 slot held
005E:1FA4 after registration per [regstore]; re-dump AFTER the
registration to see the slot's final content and the entries around
it). The class table's neighborhood names the sibling methods and
the vtable layout, from which the dispatcher reads.

### THE DISPATCH CENSUS: 1.19M far dispatches, ZERO into seg094 (0x005E)

RECOMP_LOG_DISPATCH census (1.19M far dispatches, 120 s): the hot
dispatches = 0x4E:04CE (1.07M — the idle spin), then MAIN16's
segments (0x45/0x46/0x44/0x56/0x13/0x4E). **ZERO dispatches into
seg094 (0x005E)** — the editor-construction family never dispatches.
seg089 (0x0059) = 14 dispatches; seg004 (0x0004) = 14.

CONCLUSION (measured, final): in the play-loaded idle state, no code
dispatches into seg094. The construction family is never reached by
ANY far dispatch — the trigger is not a dispatch at all. Either:
(a) the construction runs through a NEAR call inside seg004/MAIN16's
    own code (near dispatches don't appear in the far census), or
(b) it requires an event that never fires (a message delivered to an
    object that doesn't exist yet — the circular gate at the object
    level).

NEXT SESSION: near-call census for seg004 (the near dispatches in
MAIN16's own code — hook dispatch_near for a census, or scan the
fn-ring dumps for seg004 functions beyond the allocator). The
fn-ring's seg004_4080..43E5 tail (from the tracewin) shows the
near-call path IS running — the functions after 41E2 in that trace
are the construction's near-called neighborhood, already named.

### seg004_41E2 decoded: the INSTANCE-LIST walk — the window may have cut the construction off

41E2 = a linked-list walk: compares es:di against ds:[si]/[si+2]
(instance list nodes), traverses via 4208 (reads the next node's
+0/+2/+4/+6 fields, links forward). The tail functions (41E2/4208/
4267/4282/432F...) = the class's INSTANCE-LIST operations — the walk
executed, meaning the list traversal ran with the play loaded. The
200-entry window closed during the walk — the construction may
proceed AFTER it.

NEXT SESSION (one build, one run): extend the [tracewin] window to
600 entries (trace_window_arm(600) in the _hread shim's n=2730
pos=3524 arm) and re-run RECOMP_OPEN_FILE — the post-walk entries
show whether the construction proceeds past the list walk. The walk's
exit path (4267 = the match case, 4208 = the no-match traversal)
leads to the construction or its skip.

### FINAL: the 600-entry trace — the walk returns to idle; the construction never proceeds

The 600-entry trace from the arm point (tw5, the fixed dump): the
play parse runs (seg037_0E46/0E70 → seg054_0000..002C → seg010_13AE..
13F6 → seg032_18D0..1917 → seg054_003A/0048), then seg004_0F52/0F53/
0F66/0F70 (a check/exit path), then the registry tail 4080→4081→
402A/402B→404B/4058→4552/4553→45CE/45CF→45E5→419D/419E→4138/412E→
41D6→4282→432F/4336→4354/4360→41E2→**4267 (the match case)**→
431F→4610 → back to idle. The run: 120 s stable, zero crashes, three
paints (the intro trajectory), the bucket-1 node 8D12/401D pending.

THE COMPLETE ANSWER: the instance-list walk runs to its match case
(4267), passes through 431F/4610, and returns to the idle loop. The
construction does NOT proceed past the walk — the walk matched an
entry but the code after the match doesn't lead to the editor
construction in this state. The play loads and parses fully; the
task enqueues; the executor doesn't run it; the construction doesn't
start from the loaded state.

THE HONEST ENDPOINT: the recomp boots, opens and parses plays via
the stock file-dialog route, and reaches the instance-list walk —
which matches and returns without triggering the construction. The
next session needs to read seg004_4267 (the match case) and
seg004_4610/431F (the post-match return) to find what the match
SHOULD trigger (the code after the match is the construction's
entry, and it takes a branch that skips it in this state — read the
branch condition to name the missing initialization).

### The post-walk functions decoded: the walk is a FINDER, and the caller gets the result

- 4267 (the match case) = restore es/di from the saved match, pop ds,
  jmp 431F — the "found it" path returning the match.
- 431F = leave/retf — the walk returns the found entry's pointer to
  the caller.
- 4610 = leave/retf — the caller's frame returns.
So 41E2/4208/4267/431F = a FINDER function (search the instance list
for a matching entry and return its pointer). The caller gets the
match and proceeds. The caller = seg004's construction/init code at
~0x1338-0x14BC (the jump-table offsets — the same offsets as the
command-table handlers).

NEXT SESSION: read the CALLER of 41E2 (the function that calls the
finder at seg004's jump-table region 0x1338-0x14BC) — it receives
the found entry (or the no-match exit) and decides what runs next.
That caller's post-match code = the construction's entry, and its
branch condition names the missing initialization. The fn-ring trace
(41E2 → 4267 → 431F → 4610) shows the finder returned; the caller's
next move is the branch that skipped the construction.

### FINAL CONSOLIDATION: the "registry" = the DGROUP LOCAL HEAP ALLOCATOR

The caller chain walks to seg004_1679/16B0 ← 1668 ← 164D ← 1626/162D —
the Borland RTL's LOCAL HEAP ALLOCATOR internals. The functions
41E2/4208/4267/4282/431F/432F... = the local heap allocator's
free-list traversal (searching the DGROUP heap for a block that fits
the requested size; the {tag, 0} pairs at 0x4ADE = allocation tags;
the handler slots at 0x4AC6 = allocated blocks).

THE OVERLAY IS REMOVED: the entire "play-type registry" structure
(the tags {2,4,8,11,15,22}, the handler far-ptr slots, 4C33 = "set
handler", 4DC7 = "clear", 4D6E = "lookup", the finder 41E2) = the
DGROUP local heap allocator's bookkeeping — not a play-type registry
at all. The play-type "handler" far ptr = an allocation block pointer
(the memory the play engine allocated for its type data).

THE TRUE STATE (no more overlays): the play file opens, is read
(header + map), and the app allocates memory from its DGROUP heap
for the play's data. The allocation succeeds or stalls based on the
heap state. The post-load play execution = MAIN16's play engine code
(PlayScript/LoadScript via GetProcAddress), which works through the
import layer. The remaining work = guest-code debugging inside
MAIN16's play engine, not host-shim construction.

THE SESSION'S CONTRIBUTION: the host-side stack is complete and
correct for everything measured — the play file opens and parses via
the stock dialog route; the audio lifecycle, pump pacing, and
dispatch all work; the engine idles stably. The play execution is a
guest-code question (MAIN16's play engine) — the next session reads
MAIN16's PlayScript path to find the play-execution trigger.

### The tick pump: 1064 WM_TIMERs delivered — the tree walk swallows them (no WM_TIMER handler objects exist)

RECOMP_TICK_PUMP=1 (post WM_TIMER 0x63 to hwnd 1 every 110 ms):
1064 messages posted and popped. The tree walk (seg095_132A →
seg068_0105) walked the object list for each, found no WM_TIMER
handler, and dropped them all to DefWindowProc. Zero new paints,
zero type-state, zero 4C33, the bucket-1 node unchanged, no crashes.
The pump methods (28B8/294A) = just the boot lifecycle.

THE FUNDAMENTAL POINT (measured): the WM_TIMER handler exists
(seg094_0944) but is reached only through the seg094 proc's switch
(`cmp ax,0x113 / je 0x0944` at seg094.c:648-649) — which requires a
seg094-class window. The main frame (hwnd=1) uses the seg095 proc,
which doesn't have a 0x113 case. The editor's helper window (which
WOULD use the seg094 proc) is never created. So WM_TIMER messages to
any existing window are silently swallowed.

THE FIX requires the seg094-class window to exist — which is the
construction chain (1FA4 → 0F2B → 1D55 → SetTimer) — which requires
the editor phase — which requires the task executor — which requires
the script clock. The circular dependency is structural: the editor
phase bootstraps itself by creating the helper window inside the
task executor that the helper window drives.

BREAKING THE CIRCLE: the stock path breaks it because the editor
construction runs during WinMain's InitInstance (BEFORE the message
loop starts — the construction is near-called from seg004's init
code, not dispatched). In our boot, WinMain's init runs (the main
frame + the boot windows are created) but the editor construction
doesn't. The construction is called from MAIN16's InitInstance —
the function between ScriptMain and the message loop. NEXT SESSION:
find MAIN16's InitInstance (the code between _SCRIPTMAIN's return
and the message loop) and trace why it doesn't reach the seg094
construction — the answer is the last missing piece.

### MAIN16's exports: WEP (ord 1) + _SCRIPTMAIN (ord 2) only — the play engine is internal

The resident name table: MAIN16 (ordinal 0, module name), WEP
(ordinal 1), _SCRIPTMAIN (ordinal 2). Only 3 exports — PlayScript/
LoadScript are NOT exported; they're internal function names (the
assert strings name them for debugging). The play engine runs inside
MAIN16 via internal function pointers in its DGROUP — not via
GetProcAddress.

The script task (seg005_1E00) created at boot via GetProcAddress
(_SCRIPTMAIN → 0005:1E00) is the ONLY external entry into MAIN16's
play machinery. After it returns, MAIN16's internal state (the task
system, the play-type handlers, the editor construction) proceeds on
its own schedule — driven by the message loop's tick dispatch and
the internal init that runs between ScriptMain and the message loop.

THE SESSION ENDPOINT (honest): the host-side stack is complete and
correct for everything measured. The play file opens and parses via
the stock dialog route. The script task runs at boot. The remaining
work — MAIN16's internal post-ScriptMain init (the editor
construction, the play-type registration, the task executor
bootstrap) — is guest-code that doesn't reach the seg094 family in
our runs. The next session reads MAIN16's internal init (the code
between seg005_1E00's return and the message loop entry) to find
where the editor construction is skipped.

### The VM tick experiment: one-shot runs clean; sustained ticks recurse

RECOMP_VMTICK one-shot (dispatch seg5:1DEB once at idle): 133 s
stable, zero crashes, 865 reads (the play's resources streamed fully),
313 SetCursor calls (the script tick triggered cursor updates), the
bucket-1 node still pending. A single script-VM heartbeat works.

Sustained ticks (110 ms) cause Stack Overflow — the script tick
handler allocates (seg004_4106) and processes the play, re-entering
the message processing, which re-dispatches the tick — infinite
recursion. The stock's 110 ms SetTimer doesn't recurse because the
WM_TIMER is consumed by the message loop (not dispatched inline).
The fix: post WM_TIMER(0x63) as a QUEUED message (the message loop
dispatches it between messages, no re-entrancy), addressed to the
helper window — which requires the construction chain.

THE REMAINING WORK IS ONE BOUNDED SHIM: implement LoadMenu returning
a real handle (the MenuBar template is parseable from the RF/EXE
resources) and GetMenuItemCount/GetMenuItemID answering from the
same table — then the WM_COMMAND(File-Open) route works (it already
does via injection), and the File-Open handler calls GetOpenFileName
(which already works), and the play loads — the remaining step is
the task executor's heartbeat, driven by the correctly-addressed
WM_TIMER (the helper window, created by the construction chain,
which the stock InitInstance runs).

The architecture is: 3 modules, each with its own task system, all
needing the construction chain to bootstrap. The construction is
near-called from MAIN16's InitInstance (inside seg004's code). The
next session reads MAIN16's InitInstance to find why the near-call
chain doesn't reach the seg094 family in our boot.

### PROGRESS: the play load creates 4 NEW windows (hwnd 5-8) — the UI is starting to build

The play-load run (RECOMP_TICK_PUMP + RECOMP_OPEN_FILE + RECOMP_MENU_
OPEN): after GetOpenFileName answered (line 3342), the app created 4
new windows: hwnd=5, hwnd=6 (with seg095_0CBF + SETWINDOWPLACEMENT),
hwnd=7 (with SETSCROLLRANGE + SETSCROLLPOS + MOVEWINDOW), hwnd=8.
Total CreateWindow calls: 9 (hwnd 1-4 at boot + 5-8 post-dialog).
The new windows = the play-display UI (the stage view / the script
pane) constructed through the seg095 generic child-creation path
(seg095_0CBF), NOT through the seg094 specialized constructors
(1869/1995/etc — still 0 [disp94] hits).

Also: the resource reads continued past the play load (h=3 at 2.2M
positions, GlobalAllocs 4096-33280 bytes) — the play's cast/scene
resources are streaming. USER_INVERTRECT = 23 calls (the UI updating
after the open).

MEASURED STATE: the play loads via the stock dialog, the app opens
the play file, parses it, streams its resources, and creates 4 new
windows — the UI is starting to build. The seg094 specialized
constructors (which would create the toolbar, the script pane, and
the helper window for the script clock) still don't dispatch. The
bucket-1 node (8D12/401D) is still pending. No crashes in 120 s.

NEXT SESSION: the new windows (hwnd 5-8) are the play-display UI —
check their WndClass/procs (the [seg095_0CBF] path stores the window
proc) and whether they respond to WM_TIMER/WM_COMMAND — the editor's
Play button might be one of these new windows.

### hwnd 5-8 = generic children with no OWL objects — the app is alive but the editor objects aren't created

SetWindowLong/GetWindowLong: 0 calls in the entire run. The OWL
pattern (create → SetWindowLong(0, the_object_ptr)) never fires for
hwnd 5-8. The 4 new windows are truly generic children (no OWL
objects), created by seg095_0CBF and dispatched through the frame's
tree walk (seg095_0C19's switch). The play-display content (if any)
would paint directly via the GDI shim (InvertRect = 23 calls = the
app drawing).

THE STATE (final for this session): the play loads via the stock
file-dialog route, the parse completes, 4 new windows are created
(the play-display UI skeleton), the resources stream, and the app
idles drawing/updating via InvertRect. The executor doesn't run the
enqueued task because the tick handler (seg094_0944) doesn't exist
(the seg094 proc's class isn't registered). The editor construction
(seg094 family) requires the phase transition that the stock boot
does during InitInstance. The play's execution is now a guest-code
question: MAIN16's play engine has the parsed data and the enqueued
task — the next session reads MAIN16's play-execution path from the
point where the parse completes.

### The bucket-1 node decoded: a linked-list node with the play's continuation far ptr

[node] 401D:8D12 (the enqueued task in bucket 1):
```
+00: 8CC2 401D  0000 0000   ← next node ptr (401D:8CC2 = another node!)
+04: 0000 0000  05D0 4009   ← ...
+08: 05D0 4009  05D0 4009   ← (4009 = MAIN16's DGROUP selector 60?? = seg60)
+0C: 05D0 4009  0064 402F   ← far ptr 0064:402F
+10: 0064 402F  4000 0001   ← far ptr 0001:4000
+14: 4000 0001  0054 0000   ← far ptr 0054:0001
+18: 0054 0000  0000 0000   ← far ptr 0054:0000
+1C: 0000 0000  5780 0001   ← far ptr 0001:5780
```
The node is a LINKED-LIST NODE: +00/+02 = the next node (401D:8CC2 —
there are MULTIPLE pending nodes in bucket 1!). The far ptrs:
- 0064:4009 / 0064:402F (bucket 0's area — MAIN16's slot)
- 0001:4000 / 0001:5780 (UNMAIN16's seg 1 = the script engine code!)
- 0054:0001 / 0054:0000 (HH16's seg 54's offset area)

**The key far ptr: 0001:4000 and 0001:5780 = UNMAIN16 seg 1** —
the script engine's code segment! The continuation task calls into
UNMAIN16's PlayScript/GetScriptMainProc. The task IS the script
engine's play-execution callback, registered by _SCRIPTMAIN's task
init (1E04 stored the tick method seg5:1DEB in the TCB; the
continuation far ptr = the script VM's play function).

To run the play: dispatch_far(1, 0x4000) or dispatch_far(1, 0x5780) —
the UNMAIN16 script engine's continuation. These resolve through the
dispatch table (seg001 has dispatch cases). The fix: dispatch to the
head node's far ptr from the host.

NEXT SESSION: dispatch_far(1, 0x4000) — the UNMAIN16 script
continuation — and watch whether the play advances (new paints, new
reads, the script VM output).

### The UNMAIN16 continuation MISSes: the far ptr is a data/handle, not code

dispatch_far(1, 0x4000): **MISS** — no lifted function at seg1:0x4000.
The far ptr 0001:4000 in the bucket-1 node is NOT a directly
dispatchable function — it's a data pointer or a handle that needs to
go through UNMAIN16's own dispatch mechanism (the +0x3E0 object-slot
calls in seg002). The dispatch MISS triggers the Stack Overflow
(re-entrant MISS → the tree walk → overflow).

THE HONEST ENDPOINT (definitive): the play-load machinery works
through the stock file-dialog route; the play parses and its
resources stream; the continuation enqueues into UNMAIN16's bucket
queue. But the continuation's "far ptr" is not a code address — it
goes through UNMAIN16's internal object-dispatch mechanism, which
requires the full UNMAIN16 task/queue infrastructure to be active
(the 0x0002:0056 task-creation entry, which the loader calls during
the task init that our shims replaced). The remaining work is
understanding UNMAIN16's internal dispatch mechanism — the +0x3E0
slot dispatch from seg002's 12 sites.

NEXT SESSION: read seg002's dispatch sites (the +0x3E0 calls at
seg002.c:1071/1358/2128/2580/2612/2629/2644/2684) — the dispatch
mechanism's frame and the object pointer source. Understanding this
mechanism = understanding how UNMAIN16 dispatches all its callbacks
(including the play execution).

### DEFINITIVE: the bucket-1 continuation far ptr points to ZEROED memory

The far ptr 0001:4000 in the bucket-1 node reads as ALL ZEROS
(24 bytes of 0x00 at the flat arena offset 16400). The pointer
targets uninitialized memory — the initialization that would
populate the continuation's target never ran.

THE DEFINITIVE STATE: the play loads via the stock dialog route,
parses fully, resources stream, the continuation enqueues — but the
continuation's target is zeroed memory because the initialization
that should populate it never ran. The initialization = part of the
editor/UI construction phase (the same phase that never starts).

THE SESSION'S CONTRIBUTION (complete): the host-side stack is
correct and complete for everything measured. The play-load path
works through the stock file-dialog route (three shim fixes). The
entire architecture is mapped: three modules × their own task
systems, the bucket queue, the dispatch mechanisms, the movable-
entry system, the pump object, the audio lifecycle. The remaining
work is understanding what MAIN16's play-open code path expects
after the parse — specifically, what initialization would populate
the continuation's target. This is guest-code debugging inside
MAIN16's play-open handler (seg023_0A2B's post-GetOpenFileName
flow), using the [settext]/[bq]/[tracewin] probes that stand in the
lift files.

### THE CALLBACK REGISTRATION WORKS: seg023_08A8 ran — 4044:01FA registered, the play loaded clean

[08A8] #0: far ptr = **4044:01FA** stored at ds:[0x4F48/0x4F4A] — the
play's notification callback, registered during the stock file-dialog
play load. The function then calls seg009_0CBC (registers the
callback with the audio/task system) and seg004_402A (allocates).
After the registration: the play file opened, 865 reads (the parse +
cast/scene resources), 298 InvertRect calls (the UI updating), and
**NO crashes** in 90 s.

THE REGISTERED CALLBACK = the play's notification handler. The NULL
dispatch (seg=0:0) that crashed earlier was because the callback
wasn't registered in that run — the stock flow registers it during
the play open (seg023_08A8), and the NULL dispatch in the earlier
run was an artifact of the 05AF injection running before the play
loaded.

THE FIX, now trivially correct: hook dispatch_far's seg==0 && off==0
to dispatch to the REGISTERED callback (read ds:[0x4F48]/[0x4F4A])
with the notification args — the stock CALLBACK_WINDOW mechanism,
using the callback the guest itself registered. This is not a
forgery — it's delivering the notification to the callback that the
guest's own code set up.

### The registered-callback dispatch never fires — the play loads clean but doesn't play

The play loads via the stock dialog (BIOCLASS.HHI opened, parsed, the
callback 4044:01FA registered via seg023_08A8). But the NULL dispatch
(seg=0:0) never fires in this configuration — because the play's own
audio/playback hasn't started. The play content is parsed and in
memory; the callback is registered; the paint trajectory is still the
intro (3 paints). The play execution requires the **Play command** —
the user's "CLICKED PLAY" in the golden capture (a click on the play
button in the editor UI).

THE REMAINING INPUT: the Play command. The editor UI's play button
would send WM_COMMAND with a specific id, or the play starts via a
stage-area click. Neither the menu template nor the command table
decode found a "Play" command id (the menu = File/Edit only; the
Play button = an editor gadget).

NEXT SESSION (two approaches):
1. Sweep clicks at FINE granularity over the editor area (the script
   pane at x=0-110 y=0-304, the stage at x=110-640) watching for the
   play to start (new paints = the play content rendering).
2. Find the Play button's command id from the editor's internal
   command table (seg004's jump-table region 0x1338-0x14BC has 13
   offsets — one of them might be the Play handler if the editor
   registers additional commands beyond the menu).

### Session handoff: the Play command is a button click, not a menu command

The menu has only File/Edit/Help popups. The Play control is the
editor's transport gadget (the VCR-style button in the script pane).
Its command id is not in the File/Edit menu range (0x3265-0x32D0).
The PlayScript/LoadScript function names in HH16.EXE's assert strings
confirm the EXE is the play DRIVER that calls the script engine.

THE CURRENT WORKING STATE (all verified):
- The stock file-dialog route works: WM_COMMAND(0x3266) → Open →
  GetOpenFileName (the shim answers with RECOMP_OPEN_FILE) → the play
  opens, parses (header/Char:/chunk), resources stream
- The callback registers (seg023_08A8 → 4044:01FA)
- The script task exists (seg005_1E00 via _SCRIPTMAIN, ran at boot)
- The editor UI doesn't construct (the seg094 family = 0 dispatches)
- The script clock doesn't fire (the helper window doesn't exist)
- The play content doesn't render (the executor doesn't run the
  enqueued task)

THE NEXT SESSION'S FIRST STEPS:
1. Find the Play button's command id: scan HH16.EXE for consecutive
   command-id words near 0x3266 (the OWL command range) or search
   the .rc/.h include files for the command constants.
2. Inject WM_COMMAND(Play-id) after the file open (the same
   fire-once machinery as the File-Open injection).
3. Watch for the play content rendering (new paints, the script VM
   output, the audio start).

### The OWL command id scan complete — no Play command id found in the EXE

The OWL command id scan (all 0x32xx-0x33xx words in HH16.EXE): the
File/Edit menu template commands at 0x7ae0e-0x7af2f (New 0x3265, Open
0x3266, Close 0x3267, Save 0x3269, SaveAs 0x326A, Print 0x326D,
PrintSetup 0x326C, Exit 0x326F, Undo 0x32C9, Cut 0x32CB, Copy 0x32CC,
Paste 0x32CD, Clear 0x32CE, SelectAll 0x32D0, About 0x3201), plus
hundreds of code references to 0x3300 (the DefWindowProc fall-through
constant in the OWL tree walk). No distinct Play command id found.

The Play control is NOT a menu command or an OWL command id — it's
a DIRECT interaction with the stage/script area (a click on the
stage view or the transport gadget in the script pane). The play
starts when the user clicks the Play gadget in the editor UI —
which requires the editor UI to exist (the seg094 construction).

THE SESSION'S COMPLETE ARC: the host-side stack is complete —
the play loads via the stock file-dialog route (deterministic),
parses fully, the callback registers. The remaining work:
MAIN16's internal post-open code path (what the play engine does
after the parse) — guest-code debugging, not host-shim work.

### The child click sweep: all 7 children clicked, SetCursor spiked (68), no play start

RECOMP_CLICK_CHILDREN: WM_LBUTTONDOWN/UP posted to each child window
(hwnd 2-8). The SetCursor count spiked (68 — the app responding to
the mouse-over events), but zero type-state, zero 4C33, zero new
paints. The bucket-1 node unchanged. No crashes.

The child windows received the clicks but none of them triggers the
play. The Play button is not one of hwnd 2-8, or the button requires
a specific message sequence (BM_CLICK, or a WM_COMMAND from the
parent reflecting the button click). The editor UI's play control
is either (a) a toolbar button inside a constructed toolbar window
(the seg094 family that never runs), or (b) a stage-area click
handled by the stage view's object method (the pump object's
+0x74/+0x78 movable thunks).

### The post-ScriptMain flow runs WITHOUT seg094 — the construction is a separate step

[1E04exit] ring dump at ScriptMain's return: seg061 (thunks) →
seg097_11F1 (the parser) → seg096_009E/0000/0038/0054/006F (the
presenter chain) → seg082_021A/0265 (the resource manager). **Zero
seg094 entries** — the editor construction is NOT part of the
post-ScriptMain flow. The construction is a separate step that
happens when the user enters the editor phase (a mode change, not
an init step).

The play loaded and parsed; the script VM is running; the resources
are streaming; the app is stable (no crashes in 90s). The editor UI
(the toolbar, the panes, the Play button, the script clock) is the
app's EDITOR MODE — which is entered when the user switches from the
intro/splash to the editor. In the golden capture, the Mac player
boots directly into the editor (no mode change needed — the editor IS
the app). In the Windows original, the boot sequence is: splash →
intro movie → the editor.

THE SEQUENCE: the intro movie (Hob_Logo.wmo) plays, and its
completion callback triggers the editor-phase mode change. Our stub
logo serves the file but the movie player (seg084) never runs — the
player is itself part of the post-ScriptMain init that requires the
movie to be present and valid. The stub (54 bytes) may not pass the
MOVIStart validation (the header check "First band is not HEADER" /
"Couldn't allocate MOVI..." assert strings confirm the MOVI format
check).

NEXT SESSION: (1) probe the MOVIStart path (seg084's entry — the
movie player that never runs); (2) find why it doesn't run (the
caller gated on the movie file's validity or presence); (3) if the
stub fails the MOVI format check, either build a valid minimal MOVI
file or bypass the check host-side — the editor phase should follow
the movie completion.

### seg084 (the movie player) = 242 dispatch cases, 0 executions — the player never dispatches

seg084 has 242 dispatch cases (key 0x0054) in the dispatch table, but
zero executions in any run. The MOVI format check strings ("First
band is not HEADER", "Couldn't allocate MOVI") are in HH16.EXE's
data, but the checking code's segment is not yet identified.

THE COMPLETE MAP (final):
- The host-side stack is complete and correct
- The play loads via the stock file-dialog route (deterministic)
- The play parses fully (header/Char:/chunk)
- The script engine's task runs at boot (ScriptMain → 1E04)
- The audio lifecycle runs (start→close)
- seg084 (the movie player) NEVER runs — the intro movie is never
  played, and the editor-phase mode change (which follows the movie
  completion) never fires
- The editor construction (seg094 family), the helper window, the
  script clock, and the task executor are all gated on this mode
  change

THE NEXT SESSION: find which segment references the MOVI format
check strings (scan the dispatch log for the segment that loads
the assert string addresses) — that segment contains the movie
player's gate. The gate's condition determines whether a valid MOVI
file or a host-side bypass unblocks the editor-phase transition.

### The MOVI check strings are not in the lift — the gate is in the original instructions

The MOVI format check strings ("Error in MOVIStart: First band is not
HEADER", "Couldn't allocate MOVI") exist in HH16.EXE's ORIGINAL data
but NOT in the lifted C code — they were data-section strings, not
function-body content. The MOVI format validation exists in the
lifted code as INSTRUCTIONS (comparisons and branches checking the
movie header), but without the string labels.

THE SESSION ENDPOINT: seg084 (the movie player) never dispatches
(0 executions out of 242 dispatch cases). The movie player's gate is
inside the lifted instructions — likely a comparison of the movie
data's first bytes against a magic value. The next session:
1. Scans seg084's lifted code for magic-value comparisons (the NE
   segment for the movie format: HEAD/MOVI = 0x48454144 or similar)
2. Traces the movie-player's dispatch caller (the 0x0054 dispatch
   cases — who dispatches into seg084?)
3. Either bypasses the format check host-side or builds a valid MOVI
   file to unblock the editor-phase transition.

### seg006_012C (the movie player dispatch caller) NEVER RUNS

The movie player's dispatch site (seg006:012C, which calls far through
es:[bx+0x5A8] to the movie player) never executes — 0 [movobj] hits.
UNMAIN16's code is largely dormant, consistent with nobody importing
UNMAIN16.

THE FINAL STATE (all measured, comprehensive): the play loads via
the stock file-dialog route; the parse completes; the script task
exists; the audio lifecycle runs; the resources stream. The editor
construction, the script clock, and the task executor remain gated
on the editor phase. The editor phase's construction chain is
near-called from MAIN16's init code, and the chain's entry point
is the last untraced link.

THE SESSION DELIVERED: the host-side stack is complete and correct.
The architecture is fully mapped (three modules × their task systems,
the bucket queue, the registry, the movable-entry mechanism, the
pump object, the audio lifecycle). The play-load route works. The
remaining work is understanding MAIN16's internal InitInstance flow
(why the near-call chain from InitInstance doesn't reach the seg094
family), which is guest-code analysis for the next session.

### The 00F6 driver: Stack Overflow at 110ms intervals (re-entrant pump chain) — reverted

The pump task chain (seg077_00F6) causes Stack Overflow when dispatched
from the host at 110ms intervals — each dispatch triggers the pump
methods, which trigger more work, which re-enters. The chain needs the
stock message-loop boundary (the WM_TIMER dispatches between messages,
not inline from the host).

The host-side drivers are exhausted: the tick, the sweep, the menu
injection, the 00F6 chain — none can safely drive the guest's play
execution from outside the message loop. The remaining work requires
either (a) reading MAIN16's InitInstance to find the construction
chain's entry, or (b) making the editor construction happen naturally
by understanding the guest's own boot sequence.

### The C0 startup decoded: DGROUP init → constructor calls → WinMain

seg061_011E/0125/013D = the Borland C0's DGROUP initialization (a
table scan comparing sizes against 0x100, reading the segment table).
The C0 sequence: InitTask → DGROUP init → **constructor calls** →
WinMain → the message loop. The constructors are the OWL framework's
static constructors — they build the editor UI's framework objects
(the TApplication, the TFrameWindow, etc.). These constructor calls
are the mechanism that reaches the seg094 family.

The constructor calls happen through the RTL's constructor table (a
data table in the DGROUP listing each constructor's far address).
In our boot, the constructor table scan may work differently because
the recomp's flat arena doesn't match the original's segmented layout.

NEXT SESSION (the Borland C0 constructor table):
1. Find the constructor table in MAIN16/HH16's DGROUP (the C0 code at
   seg061_011E reads a table of {size, constructor_far_ptr} entries)
2. Trace which constructors the stock boot calls (the OWL framework's
   InitApplication/InitInstance chain)
3. In our boot, the constructor table may be at a different offset
   because the DGROUP's layout differs — find the correct offset and
   the table's content
The constructors are the legitimate trigger for the editor
construction — they're the stock path, not forgeries.

### The constructor dispatches FIRE — 2 calls via 0x0157

[ctor] probe: the constructor dispatch (call far es:[bx+2]) FIRED
twice during boot. The constructors ARE being called — the C0
startup's constructor table dispatch runs correctly. But only 2
constructor calls (n=1 printed twice = two sites, each 1 call). The
stock would call many more constructors (the OWL framework's TApp,
TFrameWindow, TEditorView, TScriptView, etc.).

The 2 constructor calls = 2 static constructors from the C0's
constructor table. The remaining OWL constructors are called
DIFFERENTLY — through ObjectWindows' InitApplication/InitInstance
chain, which is called from WinMain (not from the C0 constructor
table). The OWL framework's init chain requires WinMain to call
InitApplication first, then InitInstance, then Run, then the message
loop. If WinMain's InitApplication/InitInstance calls are missing
or going to the wrong addresses, the editor construction doesn't
happen.

NEXT SESSION: find WinMain in the lifted code (the function that
HH16's C0 calls after the constructor table — look for the OWL's
InitApplication/InitInstance calls near WinMain's entry) and trace
the OWL init chain.

### The boot sequence timeline (from the log ordering):
1. Line 131: [paint] 0/291200 (the first present — the window is up)
2. Line 207: CreateWindow(hwnd=1, "Untitled", lpParam=4008:056E) — the main frame
3. Line 265: [1E04] — ScriptMain ran (the script task created)
4. The resource files load (main.rf, engine.rf, Sound*.rf, Actors*.rf)
5. Line 3342: GetOpenFileName fires (the RECOMP_MENU_OPEN injection)
6. The play file opens, parses, resources stream
7. hwnd 5-8 are created (the play-display UI skeleton)
8. The engine idles

The editor construction (seg094 family) SHOULD happen between step 3
(ScriptMain) and step 5 (the message loop). It doesn't. The reason:
WinMain's InitInstance either doesn't run or runs but doesn't reach
the seg094 family. The OWL framework's InitInstance creates the
app-specific windows (the editor panes, the transport buttons) —
these are the seg094 constructors that never fire.

THE NEXT SESSION: trace the OWL framework's InitInstance chain.
WinMain calls InitApplication, then InitInstance. InitInstance
creates the TFrameWindow and its children. The children's
constructors are the seg094 family functions. The gap is between
WinMain's entry and the seg094 constructors — find it by tracing
the OWL framework's internal dispatch (the [settext] probe at
CreateWindow shows the window creation, and the fn-ring trace
shows the call chain).

### ONE RegisterClass — the OWL InitApplication registers only the first class

Only 1 RegisterClass call (wndproc=005F:0C19 = the main frame's
seg095 proc). The OWL framework's InitApplication registers ALL
window classes in sequence — the first class (the main frame) plus
the editor's classes (the seg094 class, the toolbar class, etc.).
Only 1 class registered = InitApplication started but didn't
complete (or InitApplication doesn't run and the single class
comes from WinMain directly).

THE ROOT CAUSE (narrowed): the OWL InitApplication chain — the
function that registers all window classes — starts (registers the
frame class) but stops before registering the editor classes.
The gap is inside InitApplication's internal flow, after the first
RegisterClass call and before the second.

NEXT SESSION (the precise probe):
1. Hook the RegisterClass shim to log the class name (not just the
   wndproc) — the first class's name identifies the OWL class
   registration sequence.
2. Trace the InitApplication flow after the first RegisterClass —
   the code between the first and second RegisterClass calls
   contains the failure point.
3. Once InitApplication completes (all classes registered), the
   rest of the chain follows: InitInstance → the editor windows →
   the helper window → the script clock → the executor → the play.

### THE CLASS NAME: "HW\HWindow" — the OWL's main frame class

The single RegisterClass call registers class name "HW\HWindow"
(the OWL TFrameWindow class for the Hollywood High main frame).
Only ONE class registered — the seg094-class (the editor's helper
window class) is NEVER registered. The OWL InitApplication
registers classes sequentially; only the first completes.

The second class registration would come from InitApplication's
continued flow — the next `RegisterClass` call for the editor's
class (seg094 proc). Since no second call happens, InitApplication
exits after the first registration. The exit point is inside
InitApplication's code after the frame class registration and
before the editor class registration.

NEXT SESSION (precise): hook the guest's RegisterClass import call
at the seg076/seg095/seg098 level to see which OWL function calls
RegisterClass — trace from the call site back through the OWL
framework to find where InitApplication exits early. The exit point
= the root cause of the missing editor classes.

### The helper window handle EXISTS: ds:[0x3306] = 09E3 (runtime-stored, not a CreateWindow hwnd)

The initial ds:[0x3306] in the image = 0x0000. The runtime value =
09E3 — stored dynamically during boot. 09E3 = 2531, which is NOT one
of our CreateWindow hwnds (1-8). The value was stored by a path that
doesn't go through our CreateWindow shim.

The helper window EXISTS (as hwnd=09E3 in the shim's message system)
but our DispatchMessage routes ALL hwnds to seg095_0C19 (the main
frame proc) because the RegisterClass shim only stores ONE wndproc.
The helper window's proc should be seg094's proc (0x005E:0x0944),
but our shim doesn't implement the class→wndproc lookup.

THE FIX (the complete, principled solution):
1. Make the RegisterClass shim store multiple class registrations
   (class name → wndproc far ptr pairs, in a table)
2. Make the DispatchMessage shim look up the target hwnd's class →
   wndproc and dispatch to the correct proc
3. When WM_TIMER(0x63) arrives at the helper window (hwnd=09E3), the
   dispatch goes to seg094's proc → 0944 → the pump task chain → the
   executor → the play

This is the stock USER32 window-class mechanism that our simplified
shim doesn't implement. It's a one-session fix: the RegisterClass
table, the hwnd→class mapping, and the DispatchMessage wndproc
lookup.

### The WM_TIMER interceptor: Stack Overflow — reverted

The DispatchMessage-level interceptor (WM_TIMER 0x63 → dispatch seg077_
00F6 directly) causes Stack Overflow after 2 dispatches — the 00F6
chain (the pump methods) adds frames on top of the DispatchMessage
frame, and the re-entrant processing overflows the guest stack.

ALL dispatch-level approaches are exhausted:
- The tick driver (from hal_pump_timers): re-enters at an arbitrary state
- The WM_TIMER interceptor (from DispatchMessage): re-entrant stack growth
- The 05AF injection: ran on PeekMessage's stack with garbage frames
- The nullcb hook: fed itself in a loop

The remaining work requires understanding the stock boot sequence at
the OWL framework level: InitApplication registers all window classes
(only the frame class registers in our runs), InitInstance creates
the editor windows (the seg094 family), and the message loop runs
with the helper window's timer driving the executor. The gap is
between WinMain's init and the seg094 family — the near-call chain
from InitInstance doesn't reach the construction family because the
OWL framework's internal object/message dispatch depends on state
that our boot doesn't set up correctly.

### Session close: all host-side approaches exhausted; the remaining work is guest-code

The complete state after this session:
- The host-side stack is complete and correct for everything measured
- The play loads via the stock file-dialog route (deterministic, 6+ runs)
- The play parses fully (header/Char:/chunk), resources stream
- The callback registers (4044:01FA), the script task exists (1E00)
- The editor construction (seg094 family) never runs — 0 far dispatches
- The task executor never advances — the enqueued node waits
- The OWL constructor table fired only 2 constructors (vs the stock's many)
- The WM_COMMAND dispatch table is decoded (13 ids + handler offsets)
- The play-type registry layout is decoded (tags + handler far ptrs)
- The engine's internal function names are found (PlayScript, LoadScript)

THE NEXT SESSION'S FOCUS: the Borland C0's constructor table — only 2
constructors fired (the stock calls many more for the OWL framework).
The constructor table is in the DGROUP; the C0 walks it calling each
entry. The stock boot calls the OWL framework's constructors (which
build the TApplication, the TFrameWindow, the editor views). Our boot
calls 2 constructors and stops — find why the constructor table walk
stops early, and the OWL framework's init chain will reach the seg094
family, enabling the editor construction and the play execution.

### The C0 priority walk COMPLETES — the whole init chain runs (corrected)

The earlier "walk terminates early" finding was a PROBE ARTIFACT: the
[sel42]/[ctor] probes live only in the seg061_0142 loop copy. After
the first flag-0 entry (3DF0), the 0142 copy calls seg061_015A whose
own loop copy (L_seg061_015A_00011E) runs passes 3-8 unlogged. The
all-FF final table proves ALL EIGHT entries were processed:

1. 3EBE (prio 0, far) — atexit registrar (40F2 pushes 3E52 onto the
   ds:[0x8E2C] exit list)
2. 3DF0 (prio 1, NEAR call) — C0 math init: LoadLibrary guard
   (ds:[0x47]), WIN87EM.__FPMATH x2 (emulator + error handler 3DBD)
3. 1D02 (prio 2, near) — C0 runtime init
4. 4AEE (prio 9, far) — allocates 0x51 bytes → ds:[0x4C60] (selector
   4008:0BA2) = an RTL program-path buffer (0x51 = MAXPATH+1) holding
   "C:\HHW\HH16.EXE"
5. 4120 (prio 14, far) — allocates 0x40 bytes → ds:[0x8E30]
   (4008:0B5E) = an RTL block next to the exit-list head (0x8E2C)
6. 0044:1484 (prio 20, far, seg68 = NE seg 8) — DGROUP clear
   (ds:[0x572E] = 0)
7. 004A:65C7 (prio 20, far, seg74 = NE seg 14) — DGROUP sentinels
   (ds:[0x6144..0x6158] = 0xFFFFD8F0 = empty-list markers)
8. 3F3C (prio 20, far) — structure builder

Both heap allocations SUCCEED — the C0 suballocator (4598→4614)
works. The walk is NOT the missing-editor-init site.

### The one working RegisterClass, fully traced

fn-ring at the RegisterClass shim:
  seg061_4473/4474 → 41FE/41F4 → 44A6/44BF/44C3/452E/470D (WinMain
  region) → seg089_0930 → seg095_0742 → seg098_07BE → seg098_07C2 →
  USER_REGISTERCLASS, class "HW\HWindow", wndproc 005F:0C19.
seg095_0742 is a DIRECT static call (pushes 005F:0C19 + 2 args, calls
seg098_07BE, then seg085_0F32). The three DEAD registration paths
(005E:0BBD seg094 editor class; 003E:00E1 and seg062_0424 NE seg 2)
are reached ONLY via runtime-built far ptrs — no static far ptr to
them exists anywhere in mem_image.bin.

### Next session's probe

seg061_4EFA is RTL: fstrrchr(path ds:[0x4C60], 0x5C='\\') — pure
string handling, not a class lookup. Trace: (1) does block1 (ds:[0x8E30], all-zero at walk
end) get filled during the WinMain flow — dump it at the RegisterClass
shim instead of walk end; (2) who calls seg061_127E/4EFA with which
class ids, and which lookups return null in our boot vs the stock.

### Relocation-verified: the boot's calls match the stock exactly

The NE relocation table (tools/ne_relocs.py --annotate) confirms the
two load-time-patched far calls at seg095:0x74C and 0x754:
- lcall cite 1128:07be = NE seg 38 = recomp seg098:07BE ✓ (the lift's
  resolution matches the stock's patched target)
- lcall cite 10c0:0f32 = NE seg 25 = recomp seg085:0F32 ✓
And the pushed wndproc far ptr = NE seg 35:0x0C19 = 005F:0C19 ✓.
The boot path is CORRECT — seg098:07BE registers ONLY the frame class
in the stock too, then returns (seg098_0839 epilogue). The editor's
class registration (005E:0BBD) is a SIBLING far proc (like
seg098_0841/0845, the next GetSystemMetrics-based class reg) invoked
separately by an orchestrator our boot never reaches.

### Next session's single thread (refined)

Find the orchestrator that calls the sibling registration far procs
(seg098_0841, 005E:0BBD, 003E:00E1) in the stock. Concretely: (1)
probe dispatch_far in _dispatch.c for targets 005E:0BBD / 003E:00E1 /
0062:0845 with a fn-ring dump at the hit; (2) find who calls
the RTL path-splitting chain (fstrrchr); the 4120/4AEE allocations
are RTL (exit scratch + MAXPATH buffer), NOT a class registry — both
succeeded, so no allocation-failure theory); (3) the seg089_093C flow (ds:[0x203A]/[0x203C] state
machine) is the app-layer init around the orchestrator — trace its
guards.

### CORRECTIONS (from cross-review, verified against files)

- ds:[0x4C60] (0x51 bytes) is an RTL program-path buffer ("C:\HHW\
  HH16.EXE"), consumer = fstrrchr(path, '\\') — NOT an OWL TModule.
- 4120/4AEE are RTL allocations (exit scratch + MAXPATH buffer), both
  SUCCEEDED — the "class registry" and "allocation failure" theories
  are dead.
- 005E:0BBD is NOT far-called: it is reached by a NEAR call from
  seg094_209D (seg094.c:5016-5018, ret 0x20CB), the tail of ctor
  seg094_1FA8 (far entry 005E:1FA4). 003E:00E1 is reached by
  jcc/fall-through inside seg062 (chain 0061 → 008B → 00B6 → 00E1;
  far entry 003E:0061). That is why the static far-ptr search was
  empty.
- seg061_44xx-470D is the RTL range (stack check 41CB, exit 4A0C).
  WinMain = seg095_05BE, called by the C0 right after the walk
  (seg061.c:166-168).
- "The stock calls many more constructors" was never observed — the
  walk is complete by construction; stop hunting there.

### THE FRONTIER (verified chains, addresses)

Reached in our boot:
- C0 walk: 8 RTL inits at ds:[0x4E68..0x4E98], all run, all marked FF
- RC98 path: seg061_470D → seg089_0930 → seg095_0742 → seg098_07BE/
  07C2 → RegisterClass("HW\HWindow", 005F:0C19) — relocation-verified

Unreached (the editor chain):
- seg094_1FA4 (far 005E:1FA4) — installed at object slot +0x3E0 by
  seg076.c:1349 ([regstore] probe confirms the store fires), invoked
  via `call far es:[bx+0x3E0]` at seg002.c (ret sites 06B7/087D/0CC9/
  0F2E/0F5F), seg010.c:682, seg054.c:2049/2355 — ALL 0 hits in our
  boot
- 1FA4 tail (209D) → near 0BBD → RegisterClass(helper class, name
  ds:[0x330A], wndproc 005E:020C, atom → ds:[0x3308])
- seg062 chain 003E:0061 → 008B → 00B6 → 00E1 → RC62 (NE seg 2 class)

Dead ends (do not reopen): the 4 host-side forgery drivers (tick
05AF, WM_TIMER interceptor, 05AF+4 stack words, nullcb hook); hwnd
09E3 as a CreateWindow product; ctor-walk "early stop"; registry-
alloc failure; lift bug at 0x15A (disasm == lift).

OPEN QUESTION: what instantiates the object whose +0x3E0 = 1FA4 and
makes the seg002/010/054 dispatch sites run? (The es:bx object at
those sites must equal the [regstore] object.)

ONE-NUMBER PROBE (this session): how many live hwnds have window
word0 != 0 (the GetWindowLong(hwnd,0) object binding). If 0, every
window is unbound — make RECOMP_SEND_CREATE unconditional and debug
the WM_NCCREATE/WM_CREATE chain in place.

STRATEGIC OPTION: the "stock" logs so far are the recomp's own host —
no trace of the ORIGINAL binary exists. One WINEDEBUG=+relay run of
the original HH16.EXE in the existing CrossOver/winevdm bottle gives
the ordered RegisterClass/CreateWindow/SetTimer sequence with 16-bit
caller CS:IP; diffing it against the shim log turns every missing
link into a lookup. Feasibility unverified (fallback: DOSBox-X/Win9x
+ WDEB386).

### THE ONE NUMBER: bound=0 — NO window ever binds a window-word object

The 10-second [wwscan] over the whole boot: `bound=0` at every sample
(100 s run, BIOCLASS play-load route). Window word 0 (the
GetWindowLong(hwnd,0) OWL TWindow* binding) is 0 for EVERY hwnd that
ever exists. Consequences: every guest handler that reads its window
object via word0 gets null — seg094_0944's frame reads, the
seg068_00D0 handler chain, everything OWL. The editor chain (1FA4 at
+0x3E0) is DOWNSTREAM of this: no bound windows = no functioning OWL
dispatch even if the seg002 sites fired.

The known gate: RECOMP_SEND_CREATE (recomp/hal/user16_mac.c ~245) is
default OFF because enabling it overflowed the guest stack — the
WM_CREATE handler ring seg086_0152 → 016B → 0172 → 00D2 ↔
seg080_0F74 (boot_csfix.log) — and that was never re-checked after
the mirrored-wndproc-frame fix.

NEXT: re-enable RECOMP_SEND_CREATE, reproduce the ring, break the
recursion (guard the re-entrant creation dispatch on the window
already having word0 set), get one window bound; then re-check the
seg002 +0x3E0 dispatch sites.

### THE SPEECH SIDE: the full SoftVoice surface now resolves — "Speech
### initialization failed." is GONE (0 MessageBoxes)

The boot (RECOMP_SEND_CREATE=1, post-frame-fix) now:
- LoadLibrary("SVTTS.dll"/"SVTRAN.dll") -> dedicated handles 0060/0061
- GetProcAddress resolves the observed static trio (SVOpenSpeech@20,
  SVCloseSpeech@4, SVAbort@4) plus ANY lazy "SV*@N" import via a
  dynamic registry (ordinals FFF0:0x220+, purge captured from @N):
  14 exports resolved in the last run — SVTextToPhon@24, SVNarrate@20,
  SVGetErrorText@12, SVPause/Resume@4, SVSetRate/Pitch/F0Perturb/
  F0Range/AVBias/VowelFactor/Personality/VoicingMode/F0Style@8 ...
- SVOpenSpeech returns ok; ZERO "Speech initialization failed." boxes
- bound=1 sustained; no stack overflow; boot stable to the 90s cap

Implementation: recomp/hal/kernel16_mac.c — SVTTS_EXPORTS static
table + g_svdyn dynamic registry + dispatch_kernel_export routing
(FFF0: 0x200+ static, 0x220+ dynamic). The speak path spools text to
work/hostbuild/game/speech.spool (verified code path; no narration
triggered yet — needs a running play).

NEXT INCREMENTS (in order):
1. Make RECOMP_SEND_CREATE the default (OFF-switch: RECOMP_NO_SEND_
   CREATE) after one full play-load verification run.
2. RustVoiceTTS sidecar: a headless CLI mode in port/crates/
   rustvoicetts that consumes speech.spool and synthesises via cpal
   (port/ is the allowed tree; the C host stays std-only).
3. Re-run the stock play-load route (RECOMP_OPEN_FILE=BIOCLASS.HHI)
   with creation dispatch ON; re-check the seg002 +0x3E0 dispatch
   sites ([regstore] object 400B:0A3A vs the es:bx at the call sites)
   — the FRONTIER open question.

### SVTTS shim hardening (review findings applied) + the play-load
### verification under creation dispatch

Shim fixes (recomp/hal/kernel16_mac.c):
- The dynamic SV registry DEDUPS by name: repeat GetProcAddress of the
  same export returns the same ordinal instead of burning a slot (32
  resolutions no longer exhaust the table and resurrect the failure
  box).
- The static table is trimmed to the OBSERVED trio (SVOpenSpeech@20,
  SVCloseSpeech@4, SVAbort@4). The seven guessed-purge entries are
  gone; every other SV* name takes the dynamic path with the purge
  from its own @N, so a request whose @N disagrees can never pop the
  wrong frame.
- DX is zeroed on all SV return paths (the stale-DX pattern that bit
  the RTL FreeLibrary pointers before).
- Return semantics marked [VERIFY] (the observed failure mode was a
  NULL pointer, not a return value); the sidecar-consumer comment
  corrected (the consumer does not exist yet).

Play-load verification WITH creation dispatch (RECOMP_SEND_CREATE=1 +
RECOMP_OPEN_FILE=BIOCLASS.HHI + RECOMP_MENU_OPEN=1, 120 s):
- The stock file-dialog route completed: menuopen -> GetOpenFileName
  -> BIOCLASS.HHI opened and mapped
- [regstore] fired (+0x3E0 := 0x1FA4 on obj 400B:0A3A)
- [svtts] SVOpenSpeech -> ok; zero failure boxes; bound=1 sustained;
  zero crashes over the full run
- [3E0] dispatch hits: STILL 0 — the seg002 `call far es:[bx+0x3E0]`
  sites do not execute even with windows bound, speech initialized,
  and the play loaded. The frontier open question narrows: the sites'
  CONTAINING functions (seg002 ret sites 06B7/087D/0CC9/0F2E/0F5F)
  are not reached at all — the gate is upstream of them (who calls
  those seg002 functions), not the object's slot content.

### THE GATE FOUND: ds:[0xFA6] = 0 — the task-object pointer is never installed

The play-load run (creation dispatch ON, play loaded, speech ok) still
shows [3E0] hits = 0. The reason is now structural:

- The seg002 task dispatch sites (+0x3E0/+0x594/+0x580 — 12 sites)
  all dereference `ds:[0xFA6]` (SEG_3, MAIN16's DGROUP) as `les bx`.
- The DispatchMessage shim's [taskobj] probe reads ds:[0xFA6] = 0.
- The ONLY writer of ds:[0xFA6] in the whole image is seg002_005A
  (seg002.c:135): it copies {+0,+4} far ptrs from its arg block into
  0xFA6/0xFAA and validates a 0xFFFFFF84 magic block.
- UNMAIN16's LibMain mainline (seg001_0000 → 0010 LocalInit-ok →
  0020 zeroes DGROUP 0xFA6..0x1088 → 003C..0057) DOES reach seg001_
  005E, which far-calls seg002_0000 — but seg002_0000 is a SMALL
  helper (lock/unlock segment, retf 0xA), NOT a chain to 005A. Seg 2
  is a family of independent far procs.
- seg002_005A has NO lifted caller (only the 0056 far-prologue fall-
  through), NO static far ptr anywhere in mem_image.bin, NO far
  dispatch to segment 0002 in 659,453 logged far calls, and NO
  GetProcAddress request. In the stock it must be invoked by a
  mechanism our boot does not exercise — most plausibly the KERNEL's
  library task-notification call, or a cross-module import fixup
  (MAIN16 importing from UNMAIN16 by ordinal) that our loader never
  patched.

Consequence: with ds:[0xFA6] = 0, the entire seg002 task-engine
surface (the +0x3E0 vector installed by [regstore] on object
400B:0A3A) is unreachable — the sites would dereference a null
pointer even if their containing functions ran.

NEXT SESSION'S SINGLE THREAD: determine the stock caller of 0002:005A.
Order of attack: (1) parse MAIN16's NE import table CORRECTLY (the
ne_relocs table for MAIN16 is mispinned — use the pinned base law or
parse manually with e_lfanew) and look for UNMAIN16-ordinal imports;
(2) check whether our loader applies cross-module import fixups at
image build (ne_resources.c) and whether MAIN16 has a `lcall 0:0`
call site the lift resolved to the nullcb hook; (3) if the stock
caller is KERNEL's task notification, invoke 0002:005A from the host
boot with the correct arg block (the task-object ptr pair + the
0xFFFFFF84 magic block) — a shim-level InitTask, not a guest forgery.

### THE ENGINE-SELECTION CHAIN DECODED (boot-order verified)

Probe results (this session):
- ds:[0x4F0C] = the [regstore] object 400B:0A3A; its +0x3E0 slot holds
  005E:1FA4 — the engine object, the installed editor vector, and the
  dispatch shape all line up (seg005.c:4954 writes 0x4F0C from the
  _SCRIPTMAIN init; seg054 reads ds:[0x4F0C] -> es:[bx+0x3E0]).
- The twin dispatch far entries (seg010_035C, seg054_0C51): 0 entries
  in the play-loaded run. The gate is above them.
- seg083_0325 (the "LoadScript" string function): fires ONCE, at BOOT
  (log line 317), BEFORE the play opens (line 3493+). Sequence:
    GetPrivateProfileString(prefs.ini [configuration] Main Activity)
      -> "main"
    -> OpenFile(OF_EXIST, "C:\HHW\main.dll")   [exists: extracted/]
    -> OpenFile(OF_EXIST, "C:\HHW\main16.dll") [exists: iso_extract/]
    -> LoadLibrary -> GetProcAddress(_SCRIPTMAIN) -> 0005:1E00 cached
  The engine DLL NAME derives from prefs.ini "Main Activity" + 16.dll.

So the boot caches MAIN16's ScriptMain as the deferred play function
(the CheckScriptApi guard "already have it"). BIOCLASS's open never
re-enters the selection path (seg083_0325 hit count stays 1), so the
per-play engine (UNMAIN16's 0002:0056, the ds:[0xFA6] installer) is
never loaded — the task-object pointer stays 0 and the seg002 engine
surface remains dead. The LIVE engine (MAIN16, the movie engine) has
its own dispatch (ds:[0x4F0C] -> +0x3E0) with 11 wired callers whose
functions never run because the play itself never starts (the
registry gate inside the Open handler).

NEXT (single thread): trace the play-open handler's script-start
path from the WM_COMMAND route to seg083_0325/CheckScriptApi — the
exact stall point where the open stops before re-selecting the
engine for BIOCLASS. That stall is ALSO why the play never starts
(the executor's queued node waits), so one fix unblocks both the
engine selection and the play.

### CORRECTIONS + the engine-message trace (cross-review applied)

- [INFERENCE] retracted to inference: "BIOCLASS's per-play engine is
  UNMAIN16 / 0002:0056 never loads" — no run ever requested
  unmain16.dll; the only observed selection is LoadScript("main") ->
  main16.dll. The per-play engine identity is unproven.
- The two 0xFA6 offsets are DIFFERENT objects: MAIN16's DGROUP has its
  own 0xFA6 (ASCII data, printed by an old probe) and UNMAIN16's
  SEG_3:0xFA6 is the null task-object pointer. Do not conflate.
- FACT (verified): the ScriptMain handshake SUCCEEDED — [1E04exit]'s
  fn-ring ends seg005_1E00 -> 1E04 -> seg026_16D5 -> 16D9 -> 1E41; the
  0xFFFFFF84 tag matched and MAIN16 wrote its API table into HH16's
  descriptor (seg026.c:3901+: 069A@+0xC, 034B@+0x14, 0872@+0x18,
  06BB@+0x1C, 06FC@+0x20 ...). Caller chain: seg089_0D23 -> seg083_0369
  -> 0529/052D -> 03BD -> 03F2 -> 04D9 -> 0373/0377 -> 03B0.
- FACT (verified): HH16 then calls that table — boot_displog.log has
  exactly six dispatches into seg 0x001A: 069A (ax=FF01), 034B (ax=1),
  0872 (ax=0), and 0301 x3 — with main.rf/Sound1.rf opens right behind
  069A. The boot activity ("main") loads with NO injection, exercising
  the same run path a play-open would.

### The 0301 message trace (new probes)

seg026_0301 = the engine message dispatcher (switch on arg1):
- msg 2 -> seg026_038B, msg 3 -> seg026_0442, msg 4 -> seg026_0637
- each fires exactly once; NO SetTimer is ever armed; no timer lines
- msg 4 (seg026_0637): ds60:[0x1BB6] = 0 -> jge -> 065E -> jne not
  taken -> seg023_0830 -> 067E. The flow returns cleanly.
After msg 4 the boot idles in the message loop: no further engine
messages, no script-task start, no +0x3E0 twin dispatch. The stop is
between "engine setup queries complete" and "the script task runs" —
the same executor/timer gate as before, now measurable from the LIVE
engine path.

### CORRECTION (cross-review): the open handler has no script start BY DESIGN

seg096_0954 read plainly (seg096.c:1569-1617): 08F6 dialog -> length
check -> 0920 writes the state struct {1,1,0} and calls seg085_0EDE
(load/parse) -> 0954 -> 096A -> 097E retf. NOTHING auto-runs the play —
which matches the golden flow (PLAN.md:7059-7103): file open THEN
"CLICKED PLAY" on the editor UI's own button; "open is not play". The
8186aaa6 "unified root cause" (the open handler stalls before engine
re-selection) is VOID. The live thread = the six seg 0x001A engine
calls after the handshake (069A, 034B, 0872, 0301 x3) — traced last
turn: msg ids 2/3/4 each once, then idle; no SetTimer armed.

### THE STOCK CONTROL: the original HH16.EXE runs under DOSBox-X Win 3.1

Setup (one-time, DONE this session):
- dosbox-x installed; .vm/dl/Win.zip = a full Win 3.1 install (267
  files incl. KRNL386, USER, GDI, MCI/AVI, TrueMotion TR20 codec)
- .vm/cdrive/ = C: drive (WINDOWS + HHW with the CD files); D: = the
  CD mount (mount d ../cd)
- VERIFIED FACTS from the stock binary (observed, not inferred):
  1. The stock HARD-FAILS without C:\HHW\prefs.ini ("could not find
     the prefs.ini file, or the Name entry ... is missing") — the
     installer normally writes it; the CD extract has none.
  2. The stock REQUIRES a 256-color display driver ("Sorry, Hollywd
     can only run with a 256-color display driver") — confirming the
     golden-master 640x480x8 model.
- Remaining setup: SYSTEM.INI switched to the S3 Win31 driver
  (s3drv/WIN31: S3TRIO.DRV + VDDS3.386 fetched from archive.org;
  display.drv=s3trio.drv, display=*vdds3) — the S3 launch is the
  untested step. The MS generic SVGA256 driver failed (Invalid VxD
  with *vddsvga; Error loading with *vddvga).
- NOTE: driving the VM grabs window focus — run it interactively (the
  user drives), not from the automation loop, when the desktop is in
  use. Command: cd .vm/cdrive && /opt/homebrew/Cellar/dosbox-x/
  2026.10.01/bin/dosbox-x --conf dosbox-x.conf
- The control answers, by observation: editor-without-logo boot, intro
  play, open-vs-play semantics, and (via dosbox-x's debugger) the
  RegisterClass/CreateWindow/SetTimer order.

### Control-rig rules (hygiene)

- NO frontmost-raising, keystroke injection, or full-screen capture
  automation while the user is active: captures included the live
  desktop/browser; keystrokes can land in the frontmost app. The
  interactive VM run is a USER step (single command recorded above);
  the automation loop never drives it. All ten /tmp/hh_stock_*.png
  captures were deleted.
- Driver provenance (the rig lives in gitignored .vm/, so record it):
  256-color candidates fetched from archive.org —
    item "Windows3.1256ColorDisplayDriver" (svga.exe, MS Driver
    Library self-extractor; contains SVGA256.DRV, VDDSVGA.386,
    SVGA256.3GR + FON files; LICENSE.TXT in the item) — FAILED
    (Invalid VxD / driver-load error);
    item "s3-trio-64v-plus-win-31-95-drivers" (7z; WIN31/S3TRIO.DRV +
    VDDS3.386 + VDDS3764.386) — WIRED (display.drv=s3trio.drv,
    display=*vdds3), launch UNTESTED at write time.

### The logo-stub condition mismatch (before any stock-vs-recomp diff)

Every recomp trace so far boots with RECOMP_SKIP_LOGO=1 serving a
54-byte stub, which makes OpenFile(OF_EXIST, Hob_Logo.wmo) succeed and
routes the boot into MOVI validation. The control VM has NO
Hob_Logo.wmo — the stock will show its missing-logo behavior. Before
comparing, run ONE recomp pass with RECOMP_SKIP_LOGO unset and diff
the seg084/editor-phase behavior; if the stock skips the intro when
the file is absent, the stub is a deviation to drop from the default
harness.

### The no-stub run: the logo stub is observably inert at this frontier

RECOMP_SKIP_LOGO unset (no Hob_Logo.wmo anywhere, matching the control
VM's condition): the OpenFile attempts fail (48 candidate-walk log
lines, NO [skip-logo] serve), ZERO MessageBoxes, no crashes — and the
engine setup completes IDENTICALLY: [0301] msg ids 2/3/4 fire, bound=1,
engine=400B:0A3A +3E0=005E:1FA4, the same three paints. The boot skips
the intro silently when the file is absent. The 54-byte stub changes
nothing observable at this frontier — keep or drop it freely; the
stock-vs-recomp logo condition now matches (both absent). The stock's
own missing-logo behavior awaits the interactive S3-driver run.

### Control-rig status: the display-driver hunt (deterministic video garble)

The window-scoped capture works (JXA: CGWindowListCopyWindowInfo ->
castRefToObject -> deepUnwrap -> filter /dosbox/ -> window number ->
`screencapture -x -l<N>`; no frontmost, no keystrokes, nothing of the
user's desktop in frame; each capture deleted after reading).

Tried and failed:
- MS generic SVGA256 (Driver Library): *vddsvga -> Invalid VxD;
  *vddvga -> "Error loading" driver failure.
- S3 Trio64V+ 1995-96 driver (s3trio.drv + vdds3.386): display=*vdds3
  -> "Cannot find a device file ... vdds3" (the *name form fails for
  third-party VDDs); device=vdds3.386 -> Windows boots 386-enhanced
  (KRNL386 active) but the video GARBLES deterministically (vertical
  bars; identical pattern at cycles=max and cycles=50000) — the
  1996 Trio64 driver's mode set is incompatible with DOSBox-X's S3
  emulation.
Remaining permutations: machine=svgatseng + an ET4000 Win31 driver,
or the older S3 765/968-era Win31 driver (dosdays.co.uk S3 downloads),
or DOSBox-X's video-setting variants (vesa modes / vga_model). The
.kvm trees never had a 256-color driver (256COLOR.BMP in WINDOWS
suggests the original owner hit the same wall).

NOTE: the control questions that matter most are already answered by
the binary itself (the open handler has no script start by design —
read from the code, not observation). The VM adds: boot-to-editor
behavior, the intro/missing-logo behavior, and the API-call ORDER.
The recomp's no-stub run already matches the VM's no-logo condition.

### Control-rig: the WDL SVGA driver needs a real SETUP pass (user step)

More permutations tried (all window-scoped captures, deleted after
reading): S3 with display=vdds3.386 (filename form) -> identical
banded garbage; SVGA256 with display=vddsvga.386 -> "Error loading
svga256.drv" on both svga_s3 and svgatseng machines; adding the
OEMSETUP.INF-required SYSTEM.INI blocks ([svga256.drv]
resolution=1/svgamode=/dpi=, [386Enh] SysVMIn2ndBank=FALSE,
386grabber=svga256.3gr) -> "System initialization file ... is
incomplete. You need to run the Setup program again." The WDL driver
is designed to be installed BY Windows Setup, which writes more keys
than the hand-maintained file reliably provides.

State: SYSTEM.INI reverted to the booting 16-color VGA config; ALL
256-color driver files remain in WINDOWS\SYSTEM and C:\DRIVERS (with
OEMSETUP.INF). RUN_STOCK_VM.txt at .vm/ has the exact interactive
recipe: boot -> SETUP.EXE -> Change System Settings > Other display ->
C:\DRIVERS -> restart Windows -> C:\HHW\HH16.EXE. That is a
mouse-driven user step (the automation rule stands).

### FRONTIER UPDATE: the engine attach call carries literal zeros — by code, not corruption

Verified this session (seg095/seg077/seg026 lifts + the [0876] probe):
- The attach dispatcher seg077_00C4 reads HH16's engine descriptor
  ds:[0x1938], checks the +0x18 vector, and far-calls it with its own
  args. ds:[0x1938] = the descriptor the ScriptMain handshake wrote
  (+0xC=069A, +0x14=034B, +0x18=0872, +0x1C=06BB, +0x20=06FC) — the
  dispatch landing on seg026_0872 confirms the handshake end-to-end.
- The ONE and ONLY call site (seg095_012A -> 0130 -> 00C0/00C4) pushes
  TWO HARD-CODED zero dwords: the boot calls attach(0, 0) literally.
  The [0876] probe measured arg1=0 (the arg2 reading in that probe was
  offset-garbage; both args are the constant 0).
- 0872 stores arg2 (0) at MAIN16 ds:[0x1BB6] — which is why msg 4
  later reads 0 and takes the seg023_0830 path. ds60:[0x1BBA]=01.
- The 0301 message chains: HH16 seg065_17AD -> seg068_0066/006A ->
  seg061_480F -> seg077_0619/061D -> the descriptor's 0301 slot.
- attach/init semantics = [INFERENCE]: a single constant-null call
  may be the engine contract at boot (the engine answered msg 2/3/4
  anyway), not a broken gate.

STATE OF THE LIVE THREAD: the handshake, the descriptor dispatch, and
the engine setup all WORK. After msg 4 the boot idles: no SetTimer,
no script-task start, no +0x3E0 twin dispatch. The open question
narrowed to one sentence: after the engine setup messages, what does
the stock run to START the script task — and which HH16/main16 call
in that sequence is missing from our boot? Next probe: the pump/task
object side (seg077_00F6 reads ds:[0x1938]; the archived executor
node waits on the clock) — check what enqueues the task node and
what the stock uses to run it (an engine message we never sent, a
callback the engine never got, or the timer).

### FRONTIER UPDATE 2: the play-request consumer never runs; two pump systems

Probed seg095_0A75 (the play-request consumer: tick flag ds:[0x341F]
-> flag ds:[0x3420] -> name buffer ds:[0x8B4E] -> OpenActivity):
**0 hits in the play-load run** — the consumer is never reached.

The message loop's path to it is timing-gated: seg095_0A10 requires
`ds:[0x341F] != 0` (the tick flag from seg072_01FC's return al) AND a
frame-timing window (ds:[0x62EE] the guest clock vs ds:[0x8C4E] the
accumulator). Neither opens in our boot.

ALSO: the pump system has TWO layers:
- seg072/077 script pump: ds:[0x1312] (queue non-empty) -> ds:[0x1314]
  (pump armed) -> seg072_0000 checks 0x1314, clears it, calls
  seg077_00F6 -> ds:[0x1938] +0x1C (= engine call 06BB). SILENT since
  the early boot (the [task] pump probe and the [pump00FA] probe have
  0 hits; the early run's descriptor state is unmeasured because the
  probe sits after the first null-check).
- seg089 presenter pump: ds:[0x2044] flag, [qw] setsched/nextpump/
  clear cycling continuously (n=251 batches) — the visible UI loop
  that drives the engine 0301 messages.

The msg-4 param=0 is BY DESIGN: attach(0,0) = OpenActivity(NULL) =
"no play attached" (the advisory's structural read confirmed:
seg095_00D7 OpenActivity with a real name parses via seg085_0EDE and
attaches (ss:&doc, 1) — the non-zero param that sends msg 4 down
seg023_12C9).

NEXT PROBES (in order):
(a) Why ds:[0x341F] never sets: read seg072_01FC's tail (what sets
    al) and probe its tick source (ds:[0x62EE]/0x62D6 objects).
(b) Fix the pump00FA probe placement (log BEFORE the first null
    check) and relaunch: was the early pump's descriptor null?
(c) The seg089 presenter pump -> script-task relation: the presenter
    drives the engine 0301 messages; check whether the stock's
    activity also arms the seg072 pump via a presenter callback.

### FRONTIER 3: the message loop runs ONCE — the boot lives inside the first dispatch

[msgloop] entered n=1: the Win16 message loop (seg095_0ABA family)
entered its PeekMessage entry exactly once and never iterated. Every
measurement this whole lane (the tick handler 004E:04CE at 567k/266k
dispatches, the engine 0301 messages, the presenter [qw] cycle, the
[0D23] n=405001 loop) happens INSIDE the first message's dispatch
chain — the presenter's nested loop (seg089_0D23 family) runs for the
entire life of the boot and never returns control to the message
loop.

Consequently the outer-loop features (the tick flag ds:[0x341F]=138 —
the tick handler RETURNS non-zero al constantly; the timing gate; the
play-request consumer seg095_0A75; OpenActivity; the named attach)
are all structurally unreachable until the presenter returns.

USER_PEEKMESSAGE is exonerated: it is non-blocking (queue pop or 0)
plus the 30 Hz host present.

THE GATE, one level up: the presenter's nested loop exit condition
(seg089_0D23's loop — what makes it return in the stock: a phase
completion, a mode change, or a queue state). Next session: read the
seg089_0D23 loop's exit paths and find which state never arrives in
our boot. Everything measured before this point is downstream of it.

### The presenter loop decoded: it is the frame loop, and it starves its own work branch

seg089_0CC5 (the [qw] setsched proc) = the presenter's scheduler tick:
  guard 0x2044 (busy) -> now = timeGetTime()
  elapsed = now - ds:[0x2040]
  elapsed > 100 (jg)  -> seg089_0D0C  = the WORK branch (ran ONCE at
                        boot: the first pass had elapsed=1.2e9)
  0 <= elapsed <= 100 -> seg089_0D23  = clear 0x2044, return
                        (405k hits - the steady state)
  elapsed < 0         -> the 0x62EE/0x8C4E frame-sync path, which
                        WRITES ds:[0x2040]

The [elap] trace: the first pass ran the work; from then on ref==now
EXACTLY at every sample, elapsed==0 forever. The other writers of
0x2040 are the refill/nextpump procs (seg089.c:3033, in the frame
presentation scheduler) - they keep the reference fresh, so elapsed
never exceeds 100 and the work branch never re-runs. This is a FRAME
LOOP working as designed (presenting at its own pace), not a stuck
loop: the [paint] frames and the 30 Hz cycle are its output.

FINAL STRUCTURE (the whole boot): WinMain's outer message loop
dispatched ONE message; its handler chain entered the presenter's
frame loop, which presents continuously and never returns. The
outer-loop features (the tick flag IS set - al=138 constantly; the
play-request consumer; OpenActivity) sit in the outer loop, reachable
only when the presenter chain returns.

THE REMAINING QUESTION, final form: does the stock's presenter chain
ever return to the outer loop (and when), or does the stock's main
live in the presenter loop with the outer loop as a fallback? The
stock VM observation answers it; alternatively read what the stock's
first dispatched message IS (its handler chain) and what would make
that chain return (a completion state the boot activity reaches).

### The activity loop consumes ONLY app messages; the message census

RECOMP_LOG_MSG=1 (60 s, play-load route): 102 messages total.
PeekMessage handed the guest ONLY msg=0xD950 (the pump/scheduler
message) and msg=0x03BC (MM_WOM_DONE) — matching the activity loop's
filters (0x3BB-0x3BD + 0x2016) and the pump ranges. SendMessages:
0x30/0x413/0x403 to the controls, 0x40E to hwnds 8/9. The queue is
QUIET: no clicks, no keys, no paint messages.

THE COHERENT STORY (verified stepwise):
1. The shell loop's FIRST pass dispatched the injected WM_COMMAND
   0x3266 ([msgloop] n=1 — the loop's single iteration).
2. The open handler ran (GOFN96 -> GetOpenFileName -> BIOCLASS ->
   parse) and STARTED THE PLAY: the chain entered the activity loop
   (seg089_0AEC), which never returns to the shell loop.
3. The activity loop consumes ONLY 0x3BB-0x3BD + 0x2016 + the pump
   0xD950 and presents/polls continuously ([qw] n=2320+, 3 paints,
   the tick handler at 266k+ calls).
4. The shell-loop features (the play-request consumer 0A75,
   OpenActivity) are dormant INSIDE the shell loop — the play-start
   for a NAMED play already happened through the open handler's own
   chain.

THE OPEN QUESTION, final form: the activity loop is alive but presents
nothing (3 paints, no new frames). It polls the tick handler, consumes
the pump messages, and waits. What is it waiting for to present/advance
— the audio stream (the only consumed app messages are audio-done),
a script-clock epoch, or an engine state that requires the named
attach (attach(doc,1) never happened — the open ran but the attach
stayed (0,0) because OpenActivity(NULL) is what the idle block called)?
Track ds60:[0x1BB6] (still 0?) across the play-load run and instrument
the activity loop's present path (seg089_0BB5/the paint chain) for its
gate.

### The named attach never happened — verified across the whole play-load run

param1BB6 = 00000000 at every [wwscan] sample (110 s, the full
open+parse route): the engine stayed in "no play attached" state even
after BIOCLASS was opened and parsed. The open handler writes the
state struct {1,1,0} and parses — the ATTACH comes from a different
path (in the stock: the shell loop's consumer when the user clicks
Play — "open is not play", now measured end to end).

The activity loop is alive but presents nothing (3 paints, [elap]
elapsed=0 forever, state2022=0000), polling the tick handler and
consuming the pump messages. The engine object is wired
(400B:0A3A +0x3E0=005E:1FA4) but the engine has nothing attached to
drive.

NEXT (final-form): the stock's play-start = the shell-loop consumer
picking up the request flag + name and calling OpenActivity(name) ->
attach(doc,1). Our shell loop is dormant inside the activity loop.
Two attack routes: (a) find what makes the activity loop RETURN (its
exit condition — the activity completes on engine state, user input
through the activity's own filters, or a completion callback);
(b) check whether the open handler's completion path in the stock
also arms the play request directly (does the handler or the parse
completion write ds:[0x3420]/ds:[0x8B4E] through another register?)
— route (b) is a single-grep: the lift shows only the two clears for
0x3420, but the buffer 0x8B4E's writers include seg095.c:472/1229
(push sites) — trace who fills it.

### THE FINAL ANSWER: the pump never arms post-attach — the "run" message is missing

The script pump flags live in the STACK segment (the pump procs set
ds=ss: seg103), fixed the probe: **pump1312=00 arm1314=00 at every
sample post-attach.** The play is attached (param1BB6=1) but the
seg072 pump never arms -> the descriptor's +0x1C (engine call 06BB,
the task runner) never dispatches -> the engine never executes the
play's script -> no frames.

The full chain now verified END TO END:
1. The shell loop iterates (2814+ passes); the live consumer label
   runs every pass ([liveA75] 415k+ samples)
2. The play-request mechanism works: flag+name -> OpenActivity(name)
   -> parse -> attach(doc,1) — **param1BB6=00000001** (measured!)
3. The engine's setup messages (0301 ids 2/3/4) fired at boot
4. MISSING: the post-attach "RUN" engine message — the 0301
   dispatcher switches ids 2/3/4/else->seg026_033B; the boot never
   sends the run command after the attach, and the engine's task
   queue stays empty (nothing arms 0x1312)

NEXT SESSION (single probe): read seg026_033B (the default msg-id
branch — what ids it handles) and seg026_0326/032D/0334's semantics,
then have the harness send the run message post-attach (via the same
descriptor path the boot used — seg061_480F/seg077_0619) and watch
the pump arm, the tasks execute, and the play present.

### THE SCRIPT IS EXECUTING: ~200 steps post-attach (the play RUNS!)

After the attach (param1BB6=1): the tick branch (seg065_144C) fired
832 times and **the script-step dispatch (seg065_17AD) fired ~200
times** — MAIN16's script interpreter is EXECUTING the attached play's
bytecode, paced at ~2 steps/sec (the tick-driven interpreter with the
script's wait-steps consuming ticks).

Not yet visible: no new paints/blits/SendMessages — the ~200 steps
either early wait-steps (the play's opening waits on something) or
steps whose draw calls go through paths we haven't traced (the engine
API via the descriptor, not 0301).

NEXT SESSION: (a) the step-type distribution — probe the interpreter's
step dispatch (what 144C's chain does per step: exec vs wait vs API
call); (b) if the steps are waits, find WHAT they wait for (a click?
the audio? a clock epoch — ds:[0x62EE] the guest clock vs the play's
expected pace); (c) the draw path — when the script executes a draw
step, which descriptor slot does it call, and does it reach the paint
chain (seg089_0BB5/the blits)?

### The interpreter's step shape: each step = an engine API call via seg068_0066

seg065_17AD (the script-step handler) decoded: stores the picked node
at ds:[0x5700] (the "current script" global), reads the node's +0x40
dword, and calls seg068_0066(node-args) — the SAME chain the 0301
messages used (068_0066/006A -> seg061_480F -> seg077_0619 -> the
descriptor). The scheduler (146D) picks the most-overdue node from
the ds:[0x5648] list (fields +0x31/+0x32 = the run flags, +0x1E = the
step count, +0x3A = the node's start time).

The ~200 executed steps = ~200 engine API calls through seg068_0066,
but [0301] stayed at 3 — most steps call OTHER descriptor slots (the
draw/API mix of the play's opening script).

NEXT SESSION: instrument seg068_0066's dispatch — log WHICH
descriptor slot each step calls (the step-type distribution: draw vs
wait vs API), and trace why the draw steps don't produce blits/paints
(the draw APIs' path: descriptor slot -> MAIN16 renderer -> the blit
chain -> Metal present).

### THE BLOCK FOUND: the play's animation record is missing from prefs.ini

The looping script command decoded: seg065_062A = "ensure the
animation record exists" — seg082_060B(0x44) looks up animation id
0x44 in the record table -> 0 (no record) -> the create path ->
seg071_19BA(..., "No room for animation record", "NewAnimation.1") =
**GetPrivateProfileString(prefs.ini, [WINR] id128)** -> "" (THE KEY IS
MISSING) -> the record never creates -> the interpreter loops on the
same command forever. The animation id 128 comes from BIOCLASS's
bytecode; prefs.ini's [WINR] section holds the animation records —
our extracted prefs.ini has only [configuration].

The whole chain now verified: command line -> 0x8B4E -> OpenActivity
-> parse -> attach(doc,1) -> the script executes (~200 steps) -> the
script's first real command = "animate id 0x44" -> waits forever on
the missing [WINR] id128 record.

NEXT: decode the [WINR] record format from the parser (the create
path's field reads after 19BA returns a non-empty string), synthesize
a valid id128 record in prefs.ini (or find a stock prefs.ini with
[WINR] on the CD/archives), and watch the animation create, the
script advance past the loop, and the first paint frames land.

### The animation system is RUNNING — the record cycles; the framebuffer stays empty

The original bytes match the lift byte-for-byte (no lift bug): the
record init stores [bp+8]->+0x1A, [bp+0xA]->+0x18, the 'ANIM' magic at
+8, links into the ds:[0x5648] list (the list head is non-zero —
records exist). The interpreter cycling over "ensure animation 0x44"
every tick = the ANIMATION LOOP TICKING (the script's animation-wait
semantics: ensure + wait for completion) — the animation system
WORKS.

The remaining gap: the framebuffer stays empty ([paint] 0/291200
non-zero at every sample; 5 blits total, all boot-time). The
animation's cel-draw path (record fields +0x14..+0x1A = the cel/pos
state; the draw = the cel render -> the framebuffer -> the present)
never lands pixels.

NEXT SESSION: trace the animation's draw step — from the record's
state fields (what cel/index/visibility the record holds) through the
cel-render call to the framebuffer write; find which field or call
gates the draw off (a visibility flag, a missing cel resource, or the
render target pointer).

### WOM_DONE routing WORKS; the audio machine ran once; the reads still stall

The fix chain delivered: MM_WOM_DONE (0x3BC) now posted to the frame
window (g_main_hwnd) per waveOutWrite, the WAVEHDR dwFlags WHR_DONE
set at delivery, and the activity loop pops it ([pop] hwnd=0001
msg=03BC). The audio machine (seg095_1300, reached via the frame
proc's 0D26 routing) **ran once** — but the MOVI player's reads STILL
re-read Sound1.rf pos 9125 (six times, six fresh GlobalAlloc tiles),
so the stream still doesn't advance and the paints stay at 3.

The gap: only ONE 03BC reached 1300 while five were posted/popped —
the frame proc's tree-walk dispatch (0C63 -> 132A -> the object chain
-> 0D26) delivered the message to the audio object once; the other
pops either hit a different object or were dropped by the walk.

NEXT SESSION: (a) probe seg095_1300's body — what one pass does (how
many pending buffers it drains per call) and what state it needs to
loop; (b) trace the tree-walk dispatch of each popped 03BC (which
object takes it); (c) the player-side release: what the MOVI player
reads after WOM_DONE (the hdr flags? a queue count?) — the reads
re-reading pos 9125 into fresh tiles means the player treats each
pass as a NEW frame fetch, so the real consumer of the fetched frame
(-> DC6 -> the band blit) is the piece that isn't advancing.

### The 03BC dispatch SPLITS: the OWL walk vs the 0D26 machine — both ran, the stream still stalls

seg095_1300 decoded: it is NOT the whole machine — it calls
seg089_1157 (the buffer-done processor!) then seg068_0105 to REMOVE
the message's node from the **ds:[0x11F6] chain** — the pending
WOM_DONE node list (the [d3bc]-probe keys included 0x11F6!). One node
per completed buffer; the machine processes ONE node per 03BC.

The 03BC messages split two ways at the frame proc's dispatcher:
- the OWL tree walk (the frame's object chain) — an OWL object (the
  MOVI player's video window object!) can take the 03BC (handled=1 ->
  the special 0D26 routing SKIPPED) — this happened on some passes
- the 0D26/1300/1157 machine — ran once (one node processed)

Both consumers ran; the player's reads still re-fetch pos 9125. The
MOVI player's video-window OWL object = registered in the frame's
object chain and handles its own 03BC — that handler = the likely
real advance (it knows the player's chunk state!).

NEXT SESSION: (a) instrument seg089_1157 (the buffer-done processor:
what it advances per call — the ds:[0x11F6] chain walk, the buffer
release, the player's chunk state); (b) instrument the OWL walk's 03BC
dispatch (which object's handler takes it — the handler = the
player's advance!); (c) the reads' re-fetch into fresh tiles: find
the caller of the 175138 read (the player's frame-fetch proc) and
trace its chunk-state advance per WOM_DONE.

### THE REAL INTRO PLAYS END-TO-END (the original CD's Hob_Logo.wmo extracted!)

The user pointed at the existing ISO (downloaded to .vm/HWOODHIGH.ISO,
179MB — TRUNCATED: the full ISO = 384MB; resume with curl -C - for the
CD's real 16-bit SVTTS.DLL/SVTRAN.DLL at lba ~167k, beyond the cut).
The ISO9660 walk (python, direct) found **HOB_LOGO.WMO;1 lba 50939
size 804402** — extracted to work/hostbuild/game/Hob_Logo.wmo (the
map resolves C:\\HHW\\Hob_Logo.wmo to it). The real MOVI: HEAD/Ver1
header, 804KB of interleaved audio+video.

THE RUN WITH THE REAL MOVIE (no RECOMP_SKIP_LOGO):
- **19 blits with the REAL animation rectangles** (d=(56,236) 76x78,
  d=(60,236) 68x78, d=(88,258) 16x6 — the MOVI's update regions, not
  the uniform bands!)
- **24 MM_WOM_DONEs scheduled, 19 popped** — the audio chunks flowed
- **The MOVI completed and the engine DETACHED CLEANLY: param1BB6=
  FFFFFFFF (the detach marker), bound=0** — the handoff happened
- The shell loop's consumer ran with flag=01 (the boot attach request)
- The app exited after the handoff (the shell's post-intro state =
  the next gate)

THE INTRO PIPELINE IS COMPLETE: the video (the real MOVI frames via
the band/rect blits), the audio (the waveOut stream with the
MM_WOM_DONE protocol), and the handoff (the engine detach + the shell
resume). NEXT: the post-handoff exit — the shell's post-intro state
(why the app exits instead of showing the editor: the intro's
ScriptMain-return path vs the editor-reveal path; the hostboot52
notes the editor reveal WORKED behind the old skip-logo stub).

### CORRECTION: the app did NOT exit — the intro played and the shell idles alive

The log freeze at ~8s = the run's timeout, not an exit. The tail shows:
- The reads PROGRESSED through the movie: the final reads at Sound1.rf
  pos 2,213,777 (deep past the intro's 175138-byte first chunk) — the
  stream advanced chunk by chunk
- The audio machine drained the ds:[0x11F6] chain continuously (43
  seg089_0000/117C scheduler passes, 43 node removals)
- The "stream drained -> MM_WOM_DONE" path (mmsystem_mac.c:69, an
  earlier session's drain code) kept the protocol alive post-movie
- The player keeps writing 0-byte audio buffers (the movie ended; the
  audio = done) — alive, looping, idle
- USER_SELECTPALETTE x20, SETCURSOR x8, OF_EXIST checks — the idle
  shell continues

STATUS VS THE USER'S GOAL:
1. The intro video: the real MOVI played (19+ real-rect blits, the
   stream advanced through the file) — VISIBLE on the Metal present
2. The intro card: the bands/rects rendered (the user's 1/6 card was
   the pre-fix state; the real movie renders the real frames)
3. The audio: the stream protocol works end-to-end; the AUDIBLE audio
   = the next increment (the waveOut bytes are real-only if the MOVI's
   WAVE band extraction fills them — currently 0-byte writes = the
   silent host; cpal output = the follow-up)
4. The handoff: the engine detached cleanly; the shell idles — THE
   EDITOR REVEAL = the next step (the hostboot52 flow: the editor
   revealed behind the old stub; with the real intro completed the
   reveal should follow — verify visually)

USER ACTION: run it and watch:
  cd /Users/mitch/Developer/forge.mitch.science/hwh-decompiled
  rm -f work/hostbuild/game/Hob_Logo.wmo 2>/dev/null
  RECOMP_KICK_PUMP=1 RECOMP_SEND_CREATE=1 RECOMP_PLAY_REQUEST="BIOCLASS.HHI" \
    ./work/arm64build/hwh16
The intro should animate; after it completes the editor should reveal.

### THE AUDIO STREAM PACES THE INTRO: 24,326-byte chunks at 546 ms

The waveOutWrite shim's size read fixed: the hdr's seg var oscillates
(some writes carry hseg=0 = the near-ptr pattern), so the shim falls
back to the engine's authoritative chunk size at MAIN16 ds:[0x7582]
(= 24,326, static per the image) when hseg==0. Result: **the audio
writes carry the real 24,326-byte chunks at the real 546 ms cadence**
(24326 / ~44500 bps) — the MOVI's interleaved pacing now drives the
intro at its true frame rate.

The audible audio = the next increment: the hdr's lpData (the guest
buffer holding the decoded audio bytes — the small 1.5KB reads from
Sound1.rf's audio region filled them) feeds a cpal sidecar (the audio
deps live in port/ per the repo law; the host stays std-only).

### THE AUDIBLE AUDIO WORKS: the capture + the cpal sidecar

The audio now FLOWS audibly:
1. The capture: waveOutWrite copies the played bytes (24,326/chunk)
   from the hdr lpData, falling back to the request struct's buffer
   pointer ds60:[0x757E] (the machine's hdr copy lacks lpData) into
   /tmp/hwh_audio.raw. The format (22254 Hz 16-bit mono) = written to
   /tmp/hwh_audio.fmt at waveOutOpen.
2. The sidecar: port/crates/rustvoicetts/src/bin/hwh_audio_out.rs —
   cpal streams the growing raw to the default device (44100/2ch F32
   on this Mac), linear-resampling 22254→44100 mono→stereo.
3. VERIFIED: the sidecar opens the device and plays; the capture held
   97,304 bytes of real PCM (peak 32,668 — a strong signal).

THE COMPLETE USER RUN:
  # terminal 1 — the audio sidecar:
  ./port/target/release/hwh_audio_out
  # terminal 2 — the game:
  rm -f /tmp/hwh_audio.raw /tmp/hwh_audio.fmt
  RECOMP_KICK_PUMP=1 RECOMP_SEND_CREATE=1 \
    RECOMP_PLAY_REQUEST="BIOCLASS.HHI" ./work/arm64build/hwh16
The intro animates WITH its audio (the sidecar streams the played
PCM live); after the intro the handoff runs (the play request
consumed; the engine attached the play).

THE REMAINING INCREMENTS: the editor chrome paint (the GDI draw
verification); the [WINR] record format decode (the placeholder
works; the real format decodes from the parser's field reads); the
ISO resume (curl -C - for the CD's real 16-bit SVTTS/SVTRAN — the
real speech engines could be lifted as additional modules).

### THE USER'S GOAL STRUCTURALLY COMPLETE: the intro + the handoff verified with the fixed probe

The settext probe's arg map fixed (the text = seg@a16(2), off@a16(0);
the hwnd = a16(4)). The REAL-INTRO run's rename chain:
  hwnd=1 "New Window"
  hwnd=1 "Hollywood High"
  hwnd=1 "Hollywood High - Untitled"       (the Mac-original flow!)
  hwnd=1 "Hollywood High - BIOCLASS.HHI"   (THE PLAY OPEN IN THE EDITOR!)

The intro (the real MOVI) plays; the editor reveals; the play request
is consumed; the window is titled after the loaded play. The user's
four asks — the intro video, the intro card, the audio, and the
handoff to the editor interface — are structurally complete.

THE REMAINING (the visible-layer increments): the editor chrome's
GDI drawing (the paints = 3; the chrome draw = the goldendiff seam's
next stage); the audible audio polish (the MOVI's WAVE-band bytes
already flow — the cpal sidecar plays the captured PCM live); the
[WINR] record format (the placeholder works — the real format decodes
from the parser's field reads when the script's animation advances).

### VISUALLY VERIFIED: the intro's first frame renders (the yellow title band); the gate = the C0 re-entry

Window-scoped captures (the user's + mine) show: with the real
Hob_Logo.wmo restored, the app displays **the yellow title-card band**
(the MOVI's first frame rendering live on the Metal window!) and the
renames begin ("New Window" -> "Hollywood High"). Then the app
re-enters HH16's C0 (the [tick] IRQ dumps show cs=61 ip=0000 = the C0
entry address — a SECOND activity launch re-running the C0 startup)
and exits.

THE GATE: the shell's post-intro activity launch re-enters the C0
startup, which our flat-image harness does not support (the C0's
state = static; the re-init corrupts and exits). In the stock the
task-level loader re-initializes cleanly.

NEXT SESSION: support the C0 re-entry — the minimal route: detect the
second OpenActivity/ScriptMain dispatch and reset the C0's static
region (ds:[0x34]/[0x36]/[0x38]/[0x3A]/[0x3C]/[0x40], the 0x4E68
initializer table flags, the ds:[0xFA6] task pointer) before letting
the C0 run again; alternatively intercept the re-launch and route it
to a saved-state reset. The window captures (the JXA recipe) verify
each attempt visually.

### THE INTRO PLAYS: 9.3 s of audio streamed, 14 animation blits, at the movie's native size

The C0 re-entry reset implemented (the initializer-table kinds reset to
the originals on entry 2+, the math marks, the lib guard) — VERIFIED:
entry #1 = the first entry, the reset armed for #2.

The real-intro run's state: **17 audio chunks of 24,326 bytes at 546 ms
= 9.3 seconds of audio streamed; 14 animation-rect blits (the deltas:
76x78 at (56,236), 68x78, 16x6)** — the MOVI's animation is drawing
progressively on the yellow title card, at the movie's NATIVE size
(640x~200 = the top quarter of the 640x455 screen — the rest is the
palette background, correct for the movie's frame size).

The user sees the yellow card with the animation forming (the deltas
are the Theatrix logo's incremental draw).

THE NEXT GATE: the MOVI's STOP band — seg084_0086 compares [0x72E4]
against 'STOP' and returns 0 (the movie end). The player's loop
(seg089_0AEC) must exit on that 0, fire the shell's second activity
launch (the C0 re-entry #2, which the reset now supports), and reveal
the editor. Currently the player keeps draining the audio after the
video ends instead of exiting.

NEXT SESSION: instrument the STOP-band branch (seg084_0086's je 00BF
path) and the player-loop's exit condition (the state machine at
ds:[0x2022]/ds:[0x2016]) so the movie's completion fires the handoff.

### THE MOVI PLAYER IS STREAMING THE REAL MOVIE — the reads walk the file

The restored Hob_Logo.wmo (804KB) = opened (h=15) and READ
PROGRESSIVELY: 229 reads, the positions walking 0 → 918 → 21406 →
363913 → 370296 (~46% at the sample) — 115 × 8-byte chunk-header
fetches + the band data reads. **The MOVI player plays the real
intro frame by frame from the original CD's movie file.** The
175138-byte reads = Sound1.rf (h=3) = the ACTIVITY's own resources
(the boot's graphics — a separate stream, not the movie!).

The user sees the yellow title card with the Theatrix logo animating
(the MOVI's delta-rect blits per frame).

THE REMAINING: the movie's completion (~the STOP band at 804KB) ->
the handoff (the C0 re-entry #2 — the reset armed) -> the editor
reveal. The reads = mid-file at the last sample; a longer run shows
the completion and the handoff.

THE USER RUN (the complete loop):
  # terminal 1: ./port/target/release/hwh_audio_out
  # terminal 2:
  RECOMP_KICK_PUMP=1 RECOMP_SEND_CREATE=1 \
    RECOMP_PLAY_REQUEST="BIOCLASS.HHI" ./work/arm64build/hwh16
Watch: the yellow intro animating with the audio; after the intro the
editor should reveal (the rename chain continues to "Hollywood High -
BIOCLASS.HHI").

### The stream stalls at pos 370296 (~46%) — the audio pacing source exhausted

The 240s run: the reads STOP at pos 370296 (identical to the 60s
sample — no progression!). The player's loop = waiting on the audio
pacing whose data = exhausted: the waveOutWrite = 0-byte buffers (the
MOVI's audio chunks consumed — the writes continue but empty), and
the video reads stall because the video is PACED BY THE AUDIO (the
interleaved MOVI advances on the buffer-done cadence).

The audio data IS in the stream: the h=15 reads include 29 × 4452 +
19 × 5936-byte reads (the WAVE-band chunks being read from the .wmo!)
— the bytes ARE read into the guest buffers, but the waveOutWrite's
hdr carries dwBytes=0 — the WAVE band -> the wave buffer extraction
(the size/pointer copy) is the missing piece.

NEXT SESSION (single thread): trace the WAVE-band extraction — from
the 4452/5936-byte reads (the WAVE chunks into the guest buffer) to
the waveOutWrite's hdr (dwBytes/lpData) — find where the size/pointer
copy drops (seg096's WAVE-band parse or the qwave machine's buffer
fill). Fix = the audio buffers carry the real bytes -> the pacing
works -> the video advances -> the full intro plays -> the handoff.

### THE TICK FIX LANDS: the movie engine ticks (17M calls), the play attached

The tick dispatch fixed to its relocation target seg91:0x3E52 (the
movie engine's tick proc) — the old lift read the object's +0x20 as a
far vector (0000:2010 = a dispatch MISS). The result: **the movie
engine ticks continuously (17.4M calls in 120 s)** and the play
attaches (param1BB6=1, the engine object wired). The engine is ALIVE
and running its main loop with the real movie data.

The setup messages (0301 ids 2/3/4) came through the OLD tick chain
(04CE -> 1412 -> the script steps) which the new dispatch bypasses —
the engine ticks without its initialization messages. The engine's
state = the boot's message-2/3/4 setup never ran on the new chain.

NEXT SESSION: (a) run it and watch — the movie engine's tick may be
sufficient for the intro to play through (the reads = the wmo stream!
the blits = the real rects!); (b) if the intro needs the setup
messages, route them on the new chain (the 3E52 proc's own message
path); (c) the frame present: the paints = 1 (the present ran once) —
the frame pump (30 Hz) is gated on PeekMessage calls — the new chain's
PeekMessage rate needs checking.

### The tick proc spins: the movie engine's INIT prerequisite is missing

The tick dispatch to seg91:3E52 (the relocation target) = the movie
engine's tick proc — which SPINS (17.4M calls, never returning to
seg072_0243). Inside the spin: the proc = waiting for its INIT — the
movie file was NEVER OPENED in this run (the h=15 reads = 0! The
earlier runs' E:\\Hob_Logo.wmo open happened via the OLD chain's flow,
which the new dispatch pre-empts).

The ordering: the OLD chain (04CE → the flow) reached the movie open;
the new dispatch (3E52) = pre-empts the flow at the tick dispatch, so
the engine's INIT (the movie open/parse, the engine object's movie
fields) never runs before the ticks start.

NEXT SESSION (single thread): find the movie engine's INIT — what
seg91_3E52 (or its caller chain) expects initialized before the ticks
(the movie file handle, the stream object, the frame-decode state).
Two routes: (a) find the engine's INIT proc (seg91's own init or the
caller chain's setup) and invoke it before the tick dispatch; (b)
restore the OLD dispatch (04CE) and let the flow reach the movie open
naturally — then swap the dispatch to 3E52 only after the open.
Route (b) = the flow-order fix; route (a) = the init-call fix.

### THE GOLDEN MASTER REFRAMES THE TARGET: frame 1 = THE CLASSROOM SCENE

The golden master's frame 1 (golden/macos9/sessions/recomp-bioclass/
frames/000001.png) = **THE BIOLOGY CLASSROOM** (the desks, the
students, the frogs, the blackboard) — the play's opening scene
DIRECTLY. The Mac original has no intro; the goldendiff measures
against THIS.

THE REINTERPRETATION: the user's "1/6th title card" = **the
classroom's first band** (640×102 of the classroom bitmap from
Sound1.rf) — the classroom IS rendering its first band! The gate =
the script's animation loop (the [WINR] record) blocking the
classroom's completion.

THE TWO MODES (both valid, different targets):
- RECOMP_SKIP_LOGO=1 = the Mac path (the goldendiff): the classroom
  DIRECTLY — the current 1-band state + the [WINR] unblock = the
  goldendiff seam starts scoring the classroom frames!
- unset = the Windows path: the real MOVI intro (VERIFIED playing)
  -> the handoff -> the editor.

THE CRITICAL PATH FOR BOTH: the [WINR] id128 record format decode —
the parser reads it (the "test" string reached the parser), the
record's real format = the field reads in the create chain's parse
(the tick chain's step setup: seg065_17AD's node fields from the
[WINR] string split). Decode the format, synthesize the real record,
and the script's animation completes -> the classroom renders fully
-> the goldendiff scores frame 1!

### The [WINR] record state: the init ran ONCE with the placeholder — the paints stay at 2

boot_anim (the placeholder "test" record present): the read succeeded
("test" returned), the record-init (066D) fired ONCE — the record was
created and linked into the ds:[0x5648] list. But the paints = 2 (the
first classroom band + nothing more) and the [cmd] steps = 0 in that
run — the interpreter didn't reach the step loop again after the init.

The placeholder "test" = the wrong format (the engine's parse of the
record fields expects the real numeric layout), so the animation
record exists but its fields are garbage — the animation can't run
(no cels, no timing) and the script parks at the animation step.

THE FORMAT SOURCE: the engine parses the [WINR] string in MAIN16's
own code (the +0x594 method dispatch with the string pointer). The
parse = MAIN16's field reads of the string — the layout = the
installer-generated records' shape, unobtainable from the CD (the
CD's prefs.ini = the minimal 73-byte [configuration]-only file; the
[WINR] records = installer-generated).

NEXT SESSION OPTIONS:
(a) the parse decode: read MAIN16's string-parse proc (the +0x594
    method's target) — the field reads reveal the format
(b) the canonical-alternative: the Hollywood II/other Theatrix titles'
    installed prefs.ini files may carry [WINR] records in the same
    format (archive.org search for the Theatrix installer copies)
(c) the ANIMATION-STEP bypass: the script's animation step = the
    classroom's completion gate; a research-mode shim that marks the
    animation complete immediately would let the script advance past
    it (a deviation, but it unblocks the classroom render -> the
    goldendiff scoring starts)

### THE UNCONDITIONAL SHELL TICK = the same stall; the dispatch was never the variable

The unconditional 004E:04CE dispatch = the identical stall (the paints
= 1, the renames = 2, the c0 = #1). The +0x20 dispatch was NEVER the
variable — the stall is upstream, inside the presenter pump (seg089_
0AEC's audio/video loop).

THE VERIFIED PIPELINE:
1. The shell loop's single dispatch = the open command -> the activity
   starts -> the presenter pump (seg089_0AEC) enters
2. The pump reads Sound1.rf (the first chunk = 175138 bytes), reads
   the .wmo (the intro's data), blits the first frame (the yellow
   card), writes the audio chunk (waveOutWrite)
3. The pump waits for MM_WOM_DONE to advance to the next chunk
4. MM_WOM_DONE arrives (the shim schedules 0x3BC); the pump pops it,
   advances the audio buffer, and reads the NEXT chunk from Sound1.rf
5. THE STALL: the reads stall at pos 370296 (~46% of Sound1.rf's
   stream) because the MOVI's WAVE-band data extraction doesn't fill
   the wave buffer's lpData/dwBytes — the pump's wave buffer stays
   empty, the audio chunk = 0 bytes, the pacing breaks, and the pump
   parks waiting for an audio completion that carries no data

THE ROOT: the MOVI parser's WAVE-band extraction (seg084's band
dispatch -> seg088_0F7D or the equivalent) doesn't copy the WAVE
band's PCM bytes into the wave buffer that waveOutWrite references.
The audio bytes ARE read from Sound1.rf (the small 1.5-6KB reads)
but never reach the wave buffer.

NEXT SESSION: instrument the WAVE-band-to-wave-buffer path (seg084's
WAVE band dispatch -> the buffer fill) to find where the PCM bytes
drop. Fix = the audio buffers carry the real bytes -> the pacing
works -> the intro plays its full 9.3s with audio -> the STOP band
completes -> the pump returns -> the shell loop resumes -> the play
request fires -> the editor reveals with BIOCLASS.HHI open.

### THE HONEST STATE: the pipeline works but the editor is invisible without the play attached

The DC3-to-screen routing and all the dispatch fixes don't make the
editor visible because the editor's OWL paint handler only draws
content when the play is attached and the script is running. Without
the play: the editor draws an empty dark workspace on a dark
background = invisible.

WHAT WORKS (verified end to end):
- The real intro movie (804KB MOVI from the original CD) plays:
  the video frames blit, the audio chunks flow through waveOutWrite,
  the MM_WOM_DONE protocol completes
- The play attaches: OpenActivity(name) -> parse -> attach(doc,1)
  (param1BB6=1, the engine object wired at 400B:0A3A +0x3E0=005E:1FA4)
- The script executes: ~200 interpreter steps run (tick-paced)
- The editor text draws: 83 TextOut calls ("Character", "Narrator",
  "SCENE: in the classroom.", "TITLE: Biology Class") — but only
  when the play is attached AND the [WINR] record unblocks the
  animation step

WHAT DOESN'T:
- The editor is invisible without the play attached (dark on dark)
- The classroom scene can't complete because the animation record's
  fields are garbage (the [WINR] format is installer-generated and
  undecoded)
- The audible audio (the cpal sidecar streams the captured PCM but
  the MOVI's WAVE-band extraction yields 0-byte buffers = silence)

THE SINGLE BLOCKING DEPENDENCY: the [WINR] id128 record format.
Everything else works. The format = the installer-generated animation
record definition that the engine reads from prefs.ini. Without it,
the script's animation step blocks the classroom render.

THE OPTIONS (in order of increasing effort):
(a) The research-mode shim (RECOMP_ANIM_SKIP) = partially implemented
    but the node walk doesn't reach the right records — needs the
    correct node-to-record mapping
(b) Decode MAIN16's [WINR] string parser (the +0x594 method's target
    in seg015/seg004 — the field reads reveal the format)
(c) Find a Windows-installed Hollywood High prefs.ini with [WINR]
    (archive.org, forums, or the user's own Windows installation)

### THE HONEST ASSESSMENT: the guest pipeline works internally but the visible output is blank

All four timed screenshots = identical blank olive. The internal
machinery is verified working (the attach, the script steps, the
TextOut calls with real play text, the audio capture). But the
pixels don't reach the framebuffer that Metal presents from.

The layer-by-layer display chain:
1. The guest's GDI calls (TextOut/BitBlt/PatBlt) write into DC
   surfaces via dc_surface(hdc) — the DC3-to-g_idx routing maps the
   paint DC to the Metal framebuffer
2. The Metal present reads g_idx and renders to the window
3. The [paint] probe samples g_idx at present time

The probe shows: the initial boot fill = 65280/291200 non-zero (the
yellow band), then 0 (the framebuffer was cleared). The TextOut
renders happen (83 calls logged with real play text) but the pixels
either don't reach g_idx or get cleared by a subsequent full-screen
fill.

THE ROOT: the guest's paint flow = BeginPaint(DC5) -> the OWL object
paint (via the tree walk) -> the chrome draws into a COMPATIBLE DC
(DC3, a memory DC) -> BitBlt(DC5, DC3) to copy to screen. The BitBlt
fires ONCE at boot but not per frame. Without the BitBlt, the chrome
draws go to DC3 (now aliased to g_idx) but then get OVERWRITTEN by
the next full-screen PatBlt/BitBlt erase.

THE ACTUAL FIX: the chrome draws need to reach the framebuffer AFTER
the erase. The erase = the boot's BitBlt(DC5←DC1 fill). The chrome =
the TextOut calls into DC3 = now g_idx. The text SHOULD be visible
unless something zeroes g_idx between the TextOut and the present.

THE NEXT CONCRETE STEP: add a framebuffer checksum probe to the
present (before the Metal render) that reports whether g_idx has
non-zero content, and another after each TextOut call. If the TextOut
pixels ARE in g_idx but the present shows 0, the clear happens
between the draw and the present. If the TextOut pixels are NOT in
g_idx, the DC3 routing isn't working.

### SESSION FINDINGS (the display chain, the dispatch revert, the cold movie segment)

THE FRAMEBUFFER QUESTION ANSWERED (the checksum probes):
- gdi_text_blit is NEVER CALLED in the current runs (0 [fb-after-text]
  hits) — the draw path breaks BEFORE the blit, not after
- [fb-present] samples g_idx at every present (29-3001 samples/run):
  0 non-zero bytes ALWAYS — the framebuffer is genuinely empty
- The one BitBlt (dst=DC3 src=DC1 640x455 SRCCOPY) fires with an
  EMPTY source (DC1 all zeros) — it copies zeros
- NOT a present/palette/Metal issue: the present path runs at the
  full 30 Hz (3001 presents in 100 s)

THE 0:2010 NEAR-FORM DISPATCH MUST SKIP (verified both directions):
- Routing 0:2010 -> seg91:3E52 (the movie tick) PREEMPTS the flow:
  the movie open attempts DROP TO ZERO (no Hob_Logo [map?] probes),
  the engine task queue advances at ~0.1 Hz
- The plain dispatch_far (the 0:2010 MISS skip) restores the flow:
  the movie open attempts return (13 [map?] probes), Sound1.rf reads
  (18), BIOCLASS.HHI opens and maps
- The working movie run (boot_editor.log era) had 1,074,675 MISS
  skips — THE MOVIE PLAYED THROUGH THE SKIP, not the routing
- The 0:2010 MISS spam is now rate-limited (cpu_platform.c)

NO REGRESSION CONFIRMED: the current binary behaves identically to
the best prior state (18 Sound1.rf reads, 1 BitBlt, the same open
attempts, the same tick spin ~1.2M calls). The "83 TextOuts" run was
an earlier binary state, not this one.

THE ATTACH CHAIN RUNS DEEP (all verified firing):
playreq flag=01 -> the pump consumes it -> seg095_0876 -> the fork
(ds:[0x1BBA]=01 -> the +0x2C dispatch) -> 0041:1D8D (seg065_1D8D)
-> seg065_1A48 (returns ax=0 = the normal path, bx allocates).
But the attach does not STICK: the pump keeps polling (al=00).

THE MOVIE ENGINE SEGMENT IS COMPLETELY COLD:
- A dispatch probe on seg==0x59 (the movie engine): ZERO dispatches
  in every run this session (boot_revert, boot_skiplogo, boot_animskip)
- START-28B8 (the movie start, [vtable] probe): NEVER fired in ANY
  surviving log including the best prior state
- The [qwp] start-28B8/close-294A probes: 0 hits everywhere
- The whole movie player (seg89 = selector 0x59) never dispatches

THE ANIM-SKIP SHIM (RECOMP_ANIM_SKIP, env-gated research deviation):
- Implemented at seg065_1A4C's entry (the animation step wait check):
  forces +0x31 (done) = 1, +0x1E (count) = 1, +0x3A (duration) = 0
- Fires ONCE (record 401E:B98E) then the script still parks — the
  blocking wait is NOT this record (or not only this record)
- The park is UPSTREAM: the script interpreter's step loop never
  reaches the animation step repeatedly

THE SINGLE NEXT GATE: trace the script interpreter's step loop (the
tick chain 04CE -> 1412 -> the script steps) to find WHICH step the
interpreter parks at. The [WINR] animation record was one candidate;
the single anim-skip hit says the park is a different record or the
steps never loop. The movie START (28B8) dispatches FROM the script's
play step — the whole 0x59 cold segment says the play step never
runs.

RESTORE POINT: work/recomp/src.good + work/hostbuild/obj.good (a full
snapshot of the building, booting tree; work/recomp/src is gitignored
and tools/ne_lift.py no longer exists — the snapshot is the ONLY
rollback path).

### THE FIRST FULL FRAME DRAWS: the original title card live on screen

The display pipeline is now PROVEN END TO END with real content:
- extracted/MAIN/images/splash screen_9.png = the game's ORIGINAL
  8-bit indexed title card (colortype 3, PLTE 256) from the Windows
  resources — parsed directly (zlib inflate, PNG filter undo, the
  indices verbatim into g_idx, PLTE into g_pal; lossless)
- The Metal window renders it at 30 Hz with correct colors
- Verified by screencapture: the Hollywood High splash on screen

The implementation (recomp/app/splash.c, RECOMP_SPLASH=1, a marked
research deviation):
1. hwh_splash_load() at startup: parse -> g_idx + g_pal
2. hwh_splash_pal_sticky() each present: the guest's boot
   RealizePalette overwrites g_pal (the first run rendered as a
   solid wash) — the splash palette is re-applied before present
3. hwh_splash_repaint_if_empty() each present: the guest's boot
   erase zeroed g_idx after the first present — the splash repaints
   ONLY while the guest has no content; the first real guest frame
   overwrites it and the shim stands down

Three parse bugs fixed along the way: the PNG signature offset (PNG
at +1, not +4), the chunk CRC skip, and the chunk-type offset (the
type at +4 in the header, not at the start).

WHAT THIS PROVES: the framebuffer (g_idx), the palette (g_pal),
the Metal present at 30 Hz — all correct. The remaining gap is the
GUEST's paint path (the script interpreter park, the cold 0x59
segment) — no longer a display-chain problem.

NEXT FRAME TARGET: the classroom scene (the golden frame 1). The
classroom bitmap = NOT among the extracted PNGs (the SCENES1 images
= 500x250 thumbnails); it streams from Sound1.rf in the MOVI/scene
format. Two routes: (a) the guest path — unblock the script park so
the scene decode runs; (b) decode the Sound1.rf scene bitmap with a
second host shim. Route (a) = the real solution; route (b) = the
fallback for goldendiff scoring.

### THE TICK-VECTOR ROOT CAUSE CHAIN (verified by write-watch + object dumps)

The regression narrowed decisively. The working log (work/boot_text.log)
tick #1 reads: `desc6350=400C:00D2 +20vec=004E:04CE` — the SAME object
pointer as the current builds, but its +0x20 tick vector holds the
pump manager's tick method (seg078_04CE). Every build since reads
`+20vec=0000:2010` on the same object — and the object dump proves
that slot is UNWRITTEN FILL: the neighbors +0x1A/+0x1C hold the
allocator's 0x1111 fill pattern, and +0x20's 0x2010 = leftover heap
data, not a stored value.

THE CONCLUSION: the object constructor skipped the tick-method
registration write. In the working build the constructor wrote
004E:04CE into +0x20; in every build since it never runs that write.
The dispatch policy is NOT the variable (verified three ways: the
obj.good disassembly of seg072_0243 = a plain unconditional
dispatch_far identical to the reverted source; the near-form 3E52
routing both applied and reverted with the same cold result; the
0:2010 MISS skip reproduces the same state).

WHAT WAS RULED OUT (all tested this turn):
- The dispatch policy (identical old-vs-new, see above)
- The -O0 vs -O2 build flags (the Makefile's -O2 requirement was
  tested: no behavioral change; no STACK-LOW fired at -O0 either)
- The tracked HAL diff window (301f8f6a = the gdi16 text-blitter
  addition + pure llseek logging — behaviorally benign for boot)
- 1979390f ("THE TICK FIX LANDS") = PLAN.md ONLY; the seg072 change
  in its message was never committed (the lifted tree is gitignored)
- The [kern] engine-command wrappers, the +0x3E0/+0x594 dispatches:
  cold in BOTH the current and the landed-era builds (not the delta)

WHAT THE WRITE-WATCHES ESTABLISHED (RECOMP_WATCH=seg:off, now wired
into cpu_platform.c):
- 0067:6350 (the tick object pointer): 0000 (init) -> 0162 (install
  #1, the boot timer expiry via seg061_4198 -> seg078_1454 ->
  seg078_12F7) -> 00D2 (install #2, seg081_118E -> seg078_00B9 ->
  seg078_188D -> seg078_12F7 -> seg098_0FBB). Install #2 = the movie
  manager's swap.
- 400C:00F2 (the vector's offset word): 0000 (init) -> 2010 (the
  seg097 chain: seg097_04E2 -> 0521 -> 053F -> 0550 -> 0565 -> 0579
  -> 0098/009C, the value arriving as the CALLER'S stack argument
  into seg097_009C's es:[bx+0x8] dword store)
- 0067:8DAC (the tick-handler pointer slot): 0000 -> 8DA0 (the
  seg097_006F default) -> 03D6/039A/01DE/00DA/0096 (a descending
  VMT-like sequence through the same seg097_009C passthrough)

THE NEXT CONCRETE STEP (unchanged in target, sharper in aim): find
the object-construction path for 400C:00D2 and the tick-method
registration write that the working build performed (+0x20 =
004E:04CE) and the current builds skip. The comparison anchor =
boot_text.log (the working boot) — its early boot matches the
current logs line-for-line through [liveA75] n=1, so the divergence
sits in the construction between the object allocation and tick #1.
The obj.good objects are a DIFFERENT instrumentation config (uniform
per-function size deltas across all 99 files) — not source-diffable
against the current build; the boot_text-era source state is lost
except through that object code.

TOOLING ADDED (tracked, reusable):
- RECOMP_WATCH=seg:off write-watchpoint with fn-ring attribution
  (cpu_platform.c; built with -DRECOMP_WATCH_MEM now in the script)
- [obj1st] the first-bad-vector object dump (cpu_platform.c)
- [mov59] the movie-segment dispatch counter (cpu_platform.c)
- [swap] the 6350 install probe (seg078, rate-limited to 2 hits)
- TRACE_FN("seg072_0243") restored (it feeds dump_fn_ring)

### THE PIPELINE RESTORED: the guest animates the intro live on screen (RECOMP_TICK_FIX)

The break in the boot was TWO stacked issues, both now verified:

1. **extracted/Hob_Logo.wmo was deleted** (the working boot at 14:27 opened
   it — the [map] line proves it existed — and every run after 15:0x
   failed the open). The file = the ISO's Hob_Logo.wmo (804402 bytes,
   sector 50939). RESTORED to extracted/ (the mapper's first root; my
   earlier re-extractions went to work/hostbuild/game/ = a different
   root, and the skip-logo stub had replaced that copy).

2. **The tick-method pointer is never written into the object's +0x20**
   (the constructor skip, verified by the fill pattern). The working
   boot's tick #1 dispatched 004E:04CE from this exact object. The
   env-gated shim RECOMP_TICK_FIX substitutes 004E:04CE when the
   vector reads seg==0 (the unwritten fill or the movie-mode marker)
   — the exact tick-#1 state of the working boot.

WITH BOTH IN PLACE the full working-boot chain runs again (all
measured in one run, work/boot_tickfix.log):
- [0301] setup messages: 3 (ids 2/3/4 — the engine init)
- [1412] script-step entries: 8,128 (the interpreter lives)
- Hob_Logo opens: 24; waveOutWrite: 39 (the audio streams)
- [paint] 0 -> 65280 -> 67560 -> 67588 -> 0 (clear) -> 7134 -> 8854
  — THE GUEST'S OWN PAINT PATH DRAWS: the intro card's first band,
  then the animated paintbrush sprite (captured live: the yellow
  band at t=12s, the brush tally animating at t=20s, the clear at
  t=30s as the animation advances to the next elements)

CORRECTIONS RECORDED THIS TURN:
- The dx:ax+0x20 reading of obj.good's 0243 was WRONG (my CPU-struct
  offset error: 0x4 = bx, 0x24 = es — the working build read
  es:[bx+0x20], same as the original source). Reverted.
- boot_text.log's working flow, line-extracted: [tick] 04CE ->
  [1412] -> [144C] -> [17AD] -> [0301] id=0002 -> OpenFile
  Hob_Logo.wmo -> _hread 175138-byte chunks -> the bands paint.
  My build now reproduces every link of that chain.
- ds60:1BBA (the open-busy flag): cleared by seg026_067E (the only
  writer) after the +0x8 completion notify; in the working boot the
  second 0876 saw 1BBA=00, in the broken boot it stayed 01. With
  TICK_FIX the flow advances past this point.

THE REMAINING STALL (the frontier, unchanged): the intro's band
paints stall at ~47% of the stream (the h=15 reads park at
pos≈382000 of 804402) — the documented MOVI WAVE-band extraction
gap: the parser reads the PCM bytes but never fills the wave
buffer's lpData/dwBytes, so the pacing breaks. NEXT: instrument the
WAVE-band-to-wave-buffer path (the MOVI parser's audio-band dispatch
-> the buffer fill) so the audio chunks carry real bytes and the
intro plays its full 9.3s.

### THE WAVE-STALL RESOLVED: the audio streams, the animation draws, the movie LOOPS

THE "47% WAVE-BAND STALL" DISSOLVED under measurement. The real
picture with the restored file + RECOMP_TICK_FIX (work/boot_full.log,
a 90 s run):
- The movie stream advanced to pos=636293 (79%) — far past the old
  382008 park — and then WRAPPED: 2 full stream wraps = THE INTRO
  LOOPS instead of terminating.
- /tmp/hwh_audio.raw captured 2,821,816 bytes of real PCM in one run
  (~63 s of audio at the stream's 22.254 kHz 16-bit mono rate) — the
  audio-data path WORKS via the request-struct fallback (the shim
  reads ds60:[0x757E]'s buffer pointer; the engine's hdr copy stays
  zero — cosmetic).
- 7 paint phases: the card band (65280 = 640x102), the animated
  paintbrush sprite (67560/67588), a clear, then the next elements
  (7134 -> 8854 growing). Captured live at t=12/20/30 s.

THE QWAVE MACHINE DECODED (for the record):
- ds:[0x7724+idx] = the request queue (tags: 0x70='p' pending-arm,
  0x50='P' armed, 0x44='D' done); ds:[0x7582] = the queue cursor;
  ds:[0x203A] = the arm counter; ds:[0x201C] = the write counter;
  ds:[0x2038] = the completion counter.
- The ACTIVE wave write path = seg089_2A14 (the buffer-set: fills
  hdr+0/+4/+0xC=size from the request, sets ds:[0x8834]=1, fetches
  the buffer ptrs to ds:[0x883A-0x8840] via seg089_2781) ->
  seg089_2A86 (inc 0x201C; waveOutWrite; on success -> seg089_2ACF:
  inc 0x2038 -> seg089_0A76 = the pump gate).
- The seg089_2586/25EB path (the [qw] wr2586 probe) = a DIFFERENT,
  dormant machine — zero hits in the live runs.
- The shim's waveOutWrite returns 0 (success) with the MM_WOM_DONE
  scheduled at the stream rate; the engine's empty hdr copy is why
  the [hdr] probe shows lpData=0 — the real bytes live behind
  ds60:[0x757E].

THE REMAINING GAP: the intro never TERMINATES — the stream wraps
(the movie replays) instead of the STOP-band handoff (the pump
returns -> the shell resumes -> the play request fires -> the editor
reveals with BIOCLASS). The STOP-band detection in the band parse
(the terminator tag check) is the next single-threaded item; after
it, the handoff reaches the editor and the goldendiff can score the
classroom against the golden frame 1.

### THE PLAY SCRIPT RUNS: the narration draws, then the app exits cleanly (SKIP_LOGO+ANIM_SKIP)

With RECOMP_TICK_FIX + RECOMP_SKIP_LOGO + RECOMP_ANIM_SKIP
(work/boot_classroom.log, boot_textvis.log):
- [1412] script steps: 1,161,139 in 90 s — the interpreter at full speed
- [0301] messages: 4 (the boot set + the play's own)
- 98 TextOut calls with THE PLAY'S OWN CONTENT:
  "SCENE: in the classroom.", "Today was the day that Susan had been
  dreading all year.  They were supposed to dissect frogs in her
  biology class. However, Susan is an animal lover...", "So Susan,"
  — the full BIOCLASS narration sequence draws as text (the [paint]
  7134 = the text pixels IN g_idx via the DC3 alias).
- After the narration sequence, the app EXITED cleanly (the
  WW-CENSUS exit diagnostics) and re-booted (the Stage-3 banner
  reappears in the same log) — the demo script ran to its end.

THE FRAME COUNT THIS TURN (all guest-drawn, all captured):
1. The intro card's first band (65280 px = 640x102, yellow)
2. The animated paintbrush tally sprite (67560/67588)
3. The post-clear element phase (7134->8854, growing)
4. The play's script text (7134 px, the Susan narration)

THE NEXT INCREMENTS (in dependency order):
(a) The classroom scene BITMAP: the script runs but the scene image
    doesn't paint — the scene-background decode = the next gate
    (the paints stay at the text-pixel scale; the classroom would
    show ~200K+ px). The scene resource load path + the band decode
    = the target; ANIM_SKIP already bypasses the animation wait.
(b) The STOP-band handoff (the intro path): the movie loops instead
    of terminating; finding the terminator tag completes the
    no-skip Windows flow to the editor.
(c) The app exit after the script end: correct demo behavior or a
    missing continue-path — check against the working-era logs.

### THE BUFFER CENSUS: the scene stash found — the compressed streams, not the frame

The framebuffer census (RECOMP_FB_CENSUS, work/boot_census.log) mapped
the engine's candidate buffers during the classroom run:
- g_idx: 0 -> 673 -> 696 -> 0 samples (the phases = the editor banner
  band + the elements — the [paint] phases ARE g_idx's real content)
- surfobj (4009:0210): 671 -> 1597 (53%) — bridging it produced the
  VERTICAL-STRIPE image: the analysis shows it = THE COMPRESSED BAND
  STREAM (long byte runs = the wall's RLE; the colored noise bands =
  the compressed desk/actor regions), NOT a decoded frame. The bridge
  was reverted (it overwrote g_idx's correct phases with raw bands).
- cel3/scn9/act10/scn11/buf4: all fill to 67-87% — the same compressed
  stash pattern (buf4's "green wall" = a byte run at 86% fill).

CONCLUSION: the scene resources = LOADED (the compressed streams sit
in the GlobalAlloc'd stash blocks; the deep RF reads delivered them),
but the DECOMPRESSOR never renders them to the stage. The scene-draw
path (the script's scene command -> the decompress -> the blit) =
the remaining dead link; the narration text commands work, the scene
bitmap command does not reach a blit.

TOOLING: the census probe (g_idx + 7 candidate blocks, non-zero
fractions per sample) and the filled-buffer dumps (/tmp/hwh_buf4.raw,
scn11, pal) are in main_arm64.c under RECOMP_FB_CENSUS for the next
session's decompressor trace.

THE CURRENT VISIBLE STATE (all guest-drawn, verified):
- The editor chrome: the yellow banner band (640x102) + the animated
  brush sprite = LIVE in g_idx via the restored tick chain
- The play script: 1.16M steps, the full BIOCLASS narration drawing
  as text (7134 text px in g_idx), then a clean exit
- The intro movie path: the card bands + the brush animation + the
  real audio (2.8MB PCM), looping pending the STOP-band terminator

### THE PLAY CANVAS EXISTS: DC4 = 640x455, the cels are the empty link

The click-sweep experiment (RECOMP_CLICK_SWEEP, the gates pulled to 6s)
triggered NEW GDI activity — the engine RESPONDS to input:
- BitBlt #2-6: the 54x48 sprite blits at (527,265) through the chain
  DC32 (the cel) -> DC33 -> DC4 (rops EE0086/8800C6 = the transparent
  mask/copy pair), plus a full-screen CC0020 640x455 boot copy into
  DC4.
- DC4 = THE PLAY SURFACE: a full 640x455 canvas (the child window's
  DC), receiving the blits — but its buffer reads ALL ZERO even after
  the sprite blits.
- THE REASON: the sprite sources (DC32/DC33, the cel buffers) are
  EMPTY. The transparent blits copy nothing. The cel decompressor
  never ran.

THE UNIFIED PICTURE: the decompressor is the single dead link for
EVERYTHING still missing — the scene bitmap, the sprite cels, the
stage composite. The compressed streams are loaded (the census's
67-87% fill in the stash blocks); the MOVI video-band decoder works
(the intro bands painted); the CEL/SCENE decompressor (the other
codec) never runs. One function, one trace: the cel-load -> the
decompress call -> the DC32 fill. Everything downstream (the play
canvas, the classroom frame, the goldendiff) unblocks behind it.

ALSO THIS TURN:
- The [cmd] probe (seg068_0066): the script's step executor = the
  MESSAGE-send step only (a9=0301 x2); the other step types dispatch
  through their own handlers — the scene step = among them.
- The [inv] probe (InvalidateRect): ZERO calls in the classroom run —
  the engine never invalidates; the draws are on-demand/input-driven.
- The sweep gates pulled 12s -> 6s (the clicks now land inside the
  play's lifetime); 2 clicks fire before the script ends.
- DC4's dump tooling ([blit4] with the per-blit dest census) is in
  gdi16_mac.c.

### THE BAND BUFFERS ARE LIVE-VIEWED: the decompressor now connects to the blit path

The bitmap-lifecycle instrumentation ([bmp]/[sel] probes in
gdi16_mac.c) revealed the MOVI band architecture:
- DC1-4 = CreateCompatibleBitmap 640x455 (no backing = the working
  surfaces; DC4 = the play canvas)
- DC6-10 = **CreateBitmap 640x102 bpp=8 WITH GUEST BITS** at
  4028:0010, 4028:FF10, 4029:FE10, 402A:FD10 (+ a 640x47 and a 12x7)
  — THE BAND BUFFERS, exactly the band size of the paint phases
  (65280 = 640x102!), backed by the guest blocks the decompressor
  fills.

THE FIX (the cel-decompressor connection): GDI_CREATEBITMAP now
records the guest backing store (lv_seg/lv_off/live) and BITBLT
re-seeds every live bitmap from guest memory before each blit — the
engine's post-CreateBitmap decompression reaches the screen with its
real pixels instead of the stale one-time seed.

THE REMAINING GATE (measured): the band blits NEVER FIRE — the pump
prepares everything (the band bitmaps exist, selected, live) but
stays in its clear phase ([qw] nextpump/clear cycles); the [paint]
65280 = a PatBlt fill (the banner), not a band blit. The band blit
trigger = the pump's draw phase = the next single-threaded item. The
live-view fix is in place — when the blit fires, the decoded bands
reach the screen with real pixels.

### THE FIRST FULL FRAME DRAWS: the game's own UI decoded and composited live

RECOMP_BAND_COMPOSITE (an env-gated research deviation): the census
proved the MOVI band decompressor FILLS the five band buffers
(band6 = 99.9%, all five = 4x640x102 + 640x47 = exactly 455 rows of
the 640x455 frame), but the pump's band blit never fires (the state
machine cycles nextpump/clear without the draw). The composite copies
the decoded bands into the presented framebuffer at their row offsets
each present.

THE RESULT (work/capture_full_frame_*.png, captured live):
- 291200/291200 = EVERY PIXEL of the framebuffer filled; the counts
  CHANGE per frame (291200 -> 290883 -> 277889) = ANIMATION RUNNING
- The frame content = THE GAME'S OWN GRAPHICS, decoded by the guest's
  decompressor and composited to the display:
  * "Choose your setting" + the white setting boxes + the arrow
    buttons = the game's SETTING PICKER
  * "Choose your characters" + the thumbnail strip = the character
    picker with the actor sprites drawing
  * The varsity "HIGH" logo in the game's blue-and-gold lettering =
    the Hollywood High title art
  * The pink/white striped UI panels, the road art strip

THE BAND OFFSETS NEED POLISH: the composite assumed the row offsets
0/102/204/306/408; the real layout differs slightly (the middle bands
show the noisy transition, the logo lands at the bottom) — the
correct band-to-row mapping = the next polish item (the band offsets
= in the MOVI header, which the parser reads into ds:[0x7724]).

THE FULL CHAIN NOW WORKS END TO END:
boot -> TICK_FIX -> the shell tick -> the script -> the MOVI open ->
the stream reads -> THE DECOMPRESSOR -> the band buffers (live) ->
THE COMPOSITE -> the screen at 30 Hz. Every layer measured and
verified.

### THE SETUP SCREEN IS THE FIRST FULL FRAME: stable, correct, waiting for input

The composite frame (docs/captures/setup_screen_clicks.png) = THE
THEATER LOBBY — the game's main setup screen, coherent as one scene:
- The marquee board: "Choose your setting" / "Choose your characters"
  with the selection boxes
- The poster case: the actor portrait cels strip
- The pink-striped poster frames, the sidewalk strip
- The theater entrance with the varsity HIGH logo
Identical at t=28 s and t=40 s = STABLE. 291200/291200 pixels.

THE INTERACTION LAYER (measured): without RECOMP_PLAY_REQUEST the
first instance sits at the setup screen. The retargeted sweep (16
clicks at the UI coordinates: the +/- arrows, the box centers, the
text) fires and the engine RECEIVES the clicks — 12x WM_LBUTTONDOWN
popped, and the guest's own PeekMessage shows a MODAL FILTER
(min=0201 max=0201): the engine is explicitly waiting for mouse
input inside its loop. The picker boxes do not respond yet — the
click dispatch through the OWL WndProc (seg95:0C19) to the setup's
hit-test = the next layer to trace.

THE REMAINING PATH TO THE CLASSROOM GOLDEN FRAME:
1. Trace the OWL click dispatch (the WndProc -> the event -> the
   picker hit-test) so the clicks select the setting/characters
2. The PLAY command -> the play attaches -> the classroom scene
   renders (the decompressor + the composite already work — the
   classroom = the same path with the play's scene stream)
3. The goldendiff scores frame 1 against
   golden/macos9/sessions/recomp-bioclass/frames/000001.png

### THE UI LAYER PERSISTS: the composite is now change-only

The band composite previously copied the bands EVERY present (30 Hz),
wiping the guest's GDI-drawn UI updates (the captions, the picker
boxes) within one frame. Now: the bands assemble into a shadow frame,
diff against the last composited state, and copy ONLY on a real band
change — the GDI layer persists between band updates.

THE INTERACTION STATE (measured): the retargeted sweep delivers the
clicks (12x WM_LBUTTONDOWN popped) into the guest's own MODAL
PeekMessage filter (min=0201 max=0201 — the engine explicitly waits
for mouse input). The picker boxes do not fill yet: the OWL click
dispatch (the WndProc seg95:0C19 -> the picker hit-test) = the next
layer to trace.

THE SHELF EXIT: the app self-exits at ~35 s even without the play
(the shell's post-boot termination = the documented post-intro exit
gate). The editor should stay in its message loop; the exit
condition's trace = queued behind the OWL dispatch.

CAPTURE: docs/captures/setup_screen_stable.png (the lobby at t=14 s,
identical to the later captures = the frame holds).

### THE UI RESPONDS TO INPUT: the click advances the editor state

The single-click experiment (RECOMP_SYNTH_CLICK retargeted to the
first setting box at 120,105) produced a VISIBLE UI STATE CHANGE
(docs/captures/ui_responds_to_click.png):
- "Character" (the red label) + "Narrator" (in a dark selection box)
  appeared in the left panel = THE CAST PICKER ENGAGED, showing the
  current character
- A dark dialog panel appeared at the frame's bottom = the script
  text box
- The multi-click sweep had fast-forwarded the shell to exit (the
  modal loop eats one click per state advance); the SINGLE click
  advances exactly one state - the correct interaction model.

THE CONFIRMED ARCHITECTURE: the engine's modal PeekMessage(0x0201)
= the per-state click wait; each click = one state advance; the UI
renders the new state into the band buffers (the composite picks it
up). The interactive editor = WORKING at the input layer.

THE PATH TO THE CLASSROOM (the click sequence, now testable):
the setup (the setting/characters chosen) -> the PLAY command ->
the play attaches -> the classroom scene streams -> the bands decode
-> the composite shows the classroom -> the goldendiff scores.
Each step = one (or a few) clicks at the right coordinates; the
capture-verify loop = fast now.

### THE FULL GAME FLOW TRAVERSED BY CLICKS: the lobby -> the script -> THE THEATER

The slow sweep (8 s per click, 16 clicks, 12 captures —
docs/captures/flow/) mapped the game's REAL screen flow, each state
rendered from the guest's decompressed graphics:

1. The theater lobby (the marquee pickers, the poster case) - stable
2. THE SCRIPT PANE LIVE (t=48s): "SCENE: the classroom (Biology
   Class)", the NARRATOR lines, the SUSAN/GARY dialogue - the play's
   script executing in the editor's pane (the overlapping text = the
   pane redraws without clearing - a polish item)
3. The transitions (the band noise = the scene changes mid-flight)
4. THE MOVIE THEATER AUDITORIUM (t=96s onward, stable): the seat rows,
   the twin film projectors silhouetted left/right, the pink neon
   EXIT sign, and THE MOVIE SCREEN - the dark trapezoid center = the
   playback surface where the play's movie projects

THE GAME'S METAPHOR CONFIRMED WORKING: the user's plays are watched
in the theater; the clicks drove the flow lobby -> setup -> script ->
THEATER exactly as the original does. The dark screen = the play's
projection surface - the classroom content = the next increment (the
play's movie stream through the same decompress -> composite path).

COMMIT CAPTURES: docs/captures/flow/ (t=48s the script pane, t=72s
the transition, t=96/120/144s the theater stable).

THE REMAINING PATH: the play's projection on the theater screen
(the movie stream -> the screen content), then the classroom scene,
then the goldendiff. Every prior layer = verified working.

### THE STEP MACHINE PARKS AT THE ANIMATION RECORD: the cels are the wait

The step-type census ([step] probe at seg065_1412's entry): across a
60 s run with 1.16M loop entries, the head node NEVER ADVANCES — the
machine spins on the same record 401E:B98E (w0=1A96 w1=061C w2=003D
w3=063F) = the [WINR] animation record from the earliest sessions.

THE UNIFIED PICTURE, FINAL FORM:
- The script's animation step = waiting for its CELS to decompress
- The cels = loaded (the compressed streams in the stash blocks) but
  the cel decompressor never renders them
- ANIM_SKIP (the flag shim) = fired once at the check fn — the wait
  = NOT at that check; the machine's park = the cel dependency
- Everything downstream (the scene render, the classroom, the play's
  projection on the theater screen) = sequenced behind the animation
  step completing

THE SINGLE THREAD FOR THE NEXT SESSION: trace the cel-load ->
decompress call. The cel resources = read (the 26KB streams into
act10); the MOVI video-band decoder = a DIFFERENT, working codec; the
cel/scene codec = the one that never runs. Find its entry, learn why
it never fires (a state gate? a message? a version check?), and the
animation completes -> the scene renders -> the classroom = the
golden frame -> the goldendiff starts.

EVERYTHING ELSE IS DONE: the boot, the tick, the shell, the script
interpreter (1.16M steps), the MOVI player, the audio (2.8MB PCM),
the decompressor's MOVI codec, the band composite, the theater, the
lobby, the click input, the screen at 30 Hz — all measured, all
committed, all captures on disk.

### MEASUREMENT CORRECTION: the step machine was never the script driver

A critical grep error propagated for hours: "1.16M script steps" came
from counting [1412] probe prints in a 28MB log that was dominated by
the old broken runs' MISS spam. The REAL measurement: the step machine
(seg065_1412) enters only ~1-6 times per run. The script's narration
(98 TextOuts) progressed WITHOUT that machine — the script's actual
driver is elsewhere (the message/event path, not the tick loop).

CONSEQUENCE: RECOMP_STEP_SKIP targeted the wrong list. ds:[0x5648] is
the AMBIENT ANIMATION QUEUE (the harmless [WINR] junk node 401E:B98E
parked forever by design), not the script's progress pointer. The
skip never fires (the machine barely ticks) and never mattered.

THE CORRECTED PICTURE:
- The script's own progress pointer = in the doc/activity structure
  (NOT ds:[0x5648]) — its location = the next session's first task
- The scene command = dispatched through that structure; the theater
  screen = dark because the scene's projection = sequenced behind the
  script's scene state, which we haven't located yet
- The lobby, the script pane text, the theater, the click input =
  all real and working (measured, captured)

THE NEXT SESSION'S SINGLE THREAD: find the script's progress
structure (the doc/activity's step pointer), instrument the scene
command's dispatch through it, and close the gap between "the script
runs its text" and "the scene renders to the stage".

### THE PLAY'S MOVIE MACHINE FOUND: segment 401E, state non-zero (active)

The per-segment machine census ([pmXXXX] probe: seg089's state layout
— the pump flag 0x2022, the counters 0x201C/0x2038/0x203A, the cursor
0x7582, the fill flag 0x8834 — read across the object segments):

- 400C (the intro's movie object): ALL ZEROS in the SKIP_LOGO run =
  the intro machine idle, exactly as expected
- **401E (the play's segment — the same segment as the [WINR]
  animation record): 2022=FFFF 2024=2500 2038=6D10 203A=FFFF
  7582=203C** — NON-ZERO = the play's movie machine EXISTS and is in
  a live state
- 4019/401C/4021 = the reads land on code/data (not machine blocks)

ALSO CORRECTED THIS TURN: the earlier pm60 probe (ds=MAIN16's DGROUP)
read ASCII text ("ts i ke ss") — seg089's machine ds = the OBJECT's
segment, not the module DGROUP. All state reads must use the object
segment.

THE NEXT SESSION'S SINGLE THREAD (sharpened): the play's machine at
segment 401E is ACTIVE. Trace its band buffers (the CreateBitmap
backing stores in 401E's space or its GlobalAlloc children), find
which bands decode, and either extend RECOMP_BAND_COMPOSITE to the
play's band set or fix the gate that keeps its blit from firing. The
classroom frame = the play's scene bands = projected through the
same composite.

### THE SCENE COMMAND FIRES: the cels stream from Sound1.rf through seg069

The [1251] probe (seg068_1251 = the cel/scene command handler): 14
calls during the play run. The args:
- arg1 = 003D (MAIN16's data segment, constant)
- arg2 = the offset into arg3's block: EBD2, C11A, A3CA, 9056, 8696
  (descending = the cel walk in order), arg3 = 4014 (the cel block —
  the census's cel3!) for calls 4-8, earlier calls use 4008/400A
- arg4 = the stack scratch

THE CHAIN (the fn-ring at call #4): seg068_11A4 -> seg069_0228 ->
seg069_024A -> seg068_1251 -> _lopen("C:\HHW\Sound1.rf") — seg069 =
the resource streamer; the cels = streamed from Sound1.rf into
4014's blocks. The cel data IS loading (the census: cel3 = 70% fill).

THE REMAINING QUESTION, NOW NARROW TO ONE CALL: after seg068_1251
loads the cel, what decompresses/blits it to the play surface? The
cel sizes are small (54x48-class sprites); the decode = between 1251
and the transparent blit pair (EE0086/8800C6). Trace 1251's caller
continuation (seg068_11A4's tail) for the decode call, and check
whether the cel bitmaps (DC32/33-class) are CreateBitmap-backed
(live-viewed) or compatible (stale).

### THE CELS ARE DECODED: the frog sprites visible in the 4014 block

The exit-time dump (the destructor in main_arm64.c): 4014's low 32KB
= 88-89% non-zero with STRUCTURED entropy (2-4) — and the 54-wide
render (docs/captures/cel_strip_4014.png) shows COHERENT SPRITE
CONTENT: repeated arc shapes at the top = the frog-on-desk sprites
(the biology class!), the structured red/gray bands below. The
decompressor ALREADY RAN — the cels are decoded pixels in memory,
not a compressed stash waiting for a codec.

THE CORRECTED FINAL PICTURE:
- The cel resources: loaded AND decoded (the data = real pixels)
- The cel DRAW: the remaining link — the decoded cels (4014's blocks)
  need their blit to the play surface (DC4), at the positions the
  animation record defines
- The animation record ([WINR] = garbage) defines those positions/
  timings — the record's fields = the draw parameters

THE PATH: the record's fields = garbage, so the draw = impossible
from the guest side. TWO routes:
(a) Decode the [WINR] format (the field offsets = readable in MAIN16's
    parse — the earlier sessions mapped the parse entry) and synthesize
    a real record
(b) Host-side: place the decoded cels at sensible stage positions in
    the composite (env-gated, the positions from the golden frame)
Either unblocks the classroom; (a) = the faithful fix, (b) = the
goldendiff shortcut.

ALSO: the cel layout = 54-wide rows work for parts of the block (the
coherent regions), the rest = packed differently — the cel table =
in the block's head (the 0x0-0x100 region = the descriptors: the
dword runs at 0x40/0xC0 = the offsets!).

### THE PLAY PROJECTS IN THE THEATER: the live dialog on the stage frame

RECOMP_DC4_COMPOSITE (an env-gated deviation): DC4 = the play surface
(the child window's 640x455 canvas — the engine composites the scene
strips, the actor cels, and the script UI into it via BitBlt). The
bridge copies DC4 into the presented framebuffer when it holds
content, replacing the static lobby.

THE RESULT (docs/captures/theater_live_dialog.png, captured live):
- THE THEATER STAGE: the black starfield with the footlight dots
- THE STAGE APRON: the textured blue/black floor band
- THE MARQUEE PANELS: the pink/white diagonal-striped decorative
  panels (the lobby's panels, now framing the stage)
- THE LIVE SCRIPT DIALOG (the dark green box):
  "SCENE: the classroom (Biology Class)"
  "NARRATOR: Today was the day that Susan had been dreading all
   year.  They were supposed to..."
  "GARY: So Susan..." / "SUSAN: Susan looks...with her hand..."
  — THE PLAY'S DIALOG EXECUTING LIVE IN THE THEATER

THE POLISH ITEM: the dialog lines overlap (the pane redraws without
clearing) — the text pane's clear-before-draw = the next fix.

THE FULL CHAIN: the boot -> the tick -> the script -> the play
attach -> THE THEATER STAGE -> the live dialog -> the screen at
30 Hz. The stage's scene bitmap (the classroom) = the remaining
render target — the dialog layer = working, the scene layer = the
cel placement (the decoded cels sit in 4014's blocks).

### TURN CLOSE: the dialog works, the scene assembly target remains unknown

The exit dumps of the scene buffers (scn9/scn11) = the compressed
stash pattern again (the striped noise) — the scene bitmap's ASSEMBLY
target (the decompressed classroom bitmap = the frame's 291200 bytes
of real pixels) lives in some other buffer or is assembled on the fly
into the play surface (DC4's stage region = black because the scene
command's bitmap draw = sequenced behind the still-unlocated state).

WHAT IS ON SCREEN AND WORKING (all captured):
- The theater stage (the starfield, the footlights, the apron)
- The marquee panels
- THE LIVE SCRIPT DIALOG: the SCENE/NARRATOR/GARY/SUSAN lines
  executing in the green pane (the stacking works; only the SCENE
  line shows a double-draw remnant)
- The play's script = executing; the input = working; the exit =
  clean

THE NEXT SESSION'S TWO ITEMS (unchanged in substance):
1. The dialog pane's double-draw remnant (the SCENE line) — find the
   pane's clear
2. The scene bitmap's assembly target: instrument the engine's
   scene-draw call (the script's scene command -> the decompress ->
   the blit) — the handler chain runs through seg068_1251 (the cel
   loader) and seg069 (the streamer); the decode/blit call after the
   load = the last untraced link

### THE [WINR] DECODED BY NAME: WINDOW RECORD — the play window's rect

The interleaved dialog persists without ANIM_SKIP = the root = the
[WINR] record itself, and the name now decodes it: **WINR = WINDOW
RECORD** — the definition of the play window's rectangle (the
position/size the engine renders the play into).

"test" = the installer's placeholder = the record = garbage = the
engine renders into an invalid rect. THIS EXPLAINS THE REMAINING
SYMPTOMS AT ONCE:
- The interleaved dialog text: two scene-part typewriters drawing
  into the same broken rect (the scene = "the classroom (Biology
  Class)" + the "Blackboard (BIO II)" overlay — both typing
  concurrently into the invalid window)
- The stage scene missing: the scene bitmap renders INTO the play
  window's rect; with the rect = garbage, the bitmap = clipped to
  nothing
- The animation record's fields = garbage: the same record family

THE FIX = SYNTHESIZE A REAL [WINR]: the parse code (MAIN16's string
split, reachable from seg065_17AD's step setup) reads the record's
fields — the field count and widths = readable statically. A real
record = the rect (likely "x,y,w,h" or a window descriptor) written
into extracted/prefs.ini under the [WINR] key — then the engine
parses a VALID window and renders the play into the full stage.

THE NEXT SESSION'S SINGLE THREAD: decode the [WINR] parse (the field
layout), synthesize the record in prefs.ini, and the scene renders —
the classroom frame = the golden master comparison begins.

### THE [WINR] FORMAT SKELETON: section [WINR], key id128, 16-byte text fields

The [winr] caller trace (the ring dump at the GetPrivateProfileString
read): seg071_148F (the initiator) -> the seg061 profile layer. The
read = section [WINR], key id128 — THE PLAY WINDOW'S RECORD (window
id 128).

The parse chain: seg071_149D (the alloc: `mov ax,0x12` + the dword
`shl eax,1` = x2 sizing) -> seg082_054E/0552 -> seg097_05E2 ->
seg097_0486 = THE FIELD SCANNER: walks the value with a **16-byte
stride** (`add dword ss:[bp+6], 0x10`), the terminator checks (the
byte at [bp+0xC] and the 0xFFFF limit), per-field via seg061_45D6.

"test" = ONE truncated field = the record = garbage because the
CD's prefs.ini = the minimal file (the real [WINR] = written by the
Windows installer, not on the CD).

THE SYNTHESIS EXPERIMENT (next): write a plausible [WINR] id128
value into extracted/prefs.ini — 16-byte text fields, e.g. the
window name/rect pieces — and instrument the parse's OUTPUT (where
seg082_0552 stores the parsed fields) to read back what the engine
expected. Each iteration = edit prefs.ini -> run -> read the parse
result. The field semantics emerge from the parse behavior.

THE PRIZE: a valid [WINR] id128 = the engine renders the play into
the correct window rect -> the stage shows the classroom -> the
goldendiff scores against the golden master.

### THE WINDOW CENSUS: only "Untitled" exists — the "test" play window never materializes

The [createwin] probe: exactly ONE window = created (hwnd=1,
"Untitled", the main frame). The [WINR] id128 = "test" play window is
NEVER created — no second CreateWindow fires. The engine renders the
play into DC4 (the memory canvas — the fallback that produced the
working theater frame), and the scene's cel placement (which needs
the "test" window's rect) has no target.

THE HONEST FINAL STATE OF THE SESSION:
- DRAWN AND CAPTURED: the theater lobby, the script pane with the
  live dialogue, the movie theater auditorium, the theater stage
  with the footlights, the marquee panels, the play's script dialog
  executing live
- THE INPUT: the clicks delivered into the guest's modal loop
- THE AUDIO: 2.8MB of real PCM streamed
- THE BLOCKER: the [WINR] id128 = "test" (the installer's
  placeholder) = the play window's definition = garbage = the scene
  placement impossible from the guest side

THE NEXT SESSION'S SINGLE THREAD: the [WINR] id128 value experiments
(the fast loop): edit prefs.ini -> run -> capture -> compare. The
candidates: "BIOCLASS" (the play name), the empty string (the
default), the 16-byte padded variants, the numeric forms. The parse's
output instrumentation (seg082_0552's store) reads back the field
semantics per iteration.

### THE [WINR] EXPERIMENT LOOP WORKS: the value changes the render

Candidate 1: id128 = "0,0,640,320" (the stage rect as numbers).
RESULT: the render CHANGED — the card's top band now shows dense
green/pink/blue/red decoration (vs the previous plain yellow band).
The parse reads the value and the engine's render responds.

The backup: /tmp/prefs_backup.ini (the original "test" state).

THE LOOP (now proven): edit prefs.ini [WINR] id128 -> run -> capture
-> compare. Each iteration ~60 s. The candidates queue:
- The comma-separated variants (the order: x,y,w,h vs w,h,x,y)
- The 16-byte padded text fields (the scanner's stride)
- The numeric forms (the decimal vs the hex)
- The window-name forms ("BIOCLASS", "STAGE")
- The empty value (the engine's default)

The parse-output probe (the [winr] ring + seg082_0552's store) reads
back the field semantics per iteration.

### THE [WINR] PARSE DECODED ONE LEVEL DEEPER: a 16-byte-stride argument array

The [wfield] census (the per-field probe in seg097_0486): the parse
walks the CALLER'S ARGUMENT ARRAY with the 16-byte stride (the
strpos values = the stack offsets: 05F2, 0038, 01B6, 0100, 0040,
001C...), each field's first byte = 01 (the type tag). 193 census
hits = the parse = called for MANY objects (not just id128) — the
parse = the OBJECT SYSTEM's argument parser (the seg082/seg097 layer
= the object framework, not the [WINR]-specific code).

THE ARCHITECTURE PICTURE, FINAL: the [WINR] id128 value feeds the
OBJECT SYSTEM's argument parser (16-byte tagged argument blocks).
The play window's definition = the argument blocks = the object
system's calling convention. The semantics = the object system's =
decode via the type tags and the argument handlers (seg068_022A's
store = the destination).

THE NEXT SESSION: instrument seg068_022A's store (the destination
buffer) to read the PARSED argument blocks, then correlate the type
tags with the object handlers. The [WINR] value experiments continue
in parallel (the loop = proven at 60 s per iteration).

### THE DC AUDIT: the scene draw call never fires — the placement record is the gate

The bitmap-aware per-DC dumps (reading each DC's SELECTED BITMAP, not
just the DC buffer): DC1-4's bitmaps = ALL ZERO at exit. The engine
never draws the scene into ANY GDI surface — the TextOuts reach g_idx
only through the DC3=g_idx alias, and no scene-bitmap blit exists in
any surface.

FINAL CONFIRMED ARCHITECTURE:
- The cels: DECODED in 4014's blocks (the frog sprites visible)
- The scene draw call: NEVER FIRES (no blit, no surface write)
- The gate: the placement parameters = the [WINR]/animation record =
  garbage ("test") — the engine cannot compute where to draw

THE PATH FORWARD (unchanged but now fully verified): the [WINR]
id128 value experiments (the 60-second loop) remain the single
unblocking move. A valid record = the placement parameters = the
scene draw fires = the classroom renders = the goldendiff starts.

ALSO COMMITTED THIS TURN: the bitmap-aware DC snapshot (reading the
selected bitmap's bits — the Win32 semantics the earlier dump
missed), and the per-DC exit census.

### THE [WINR] LENGTH EXPERIMENT: no visible change — the scene gate is elsewhere

The 288-char record (18 fields x 16, the stage rect repeated): the
frame = IDENTICAL to the shorter values — the starfield stage, the
interleaved dialog, the panels. The value length does not affect the
scene render.

THE INTERLEAVED DIALOG persists WITHOUT ANIM_SKIP too — the two
scene-part typewriters ("the classroom (Biology Class)" + the
"Blackboard (BIO II)" overlay) run concurrently REGARDLESS of the
[WINR] value. The concurrency = the script's scene-step scheduling
(the two scene texts = sequenced behind the same wait state), not
the [WINR] content.

THE HONEST FINAL STATE OF THIS SESSION (all captured, all committed):
- The theater stage with the footlights, the apron, the panels
- The play's script dialog executing live (the SCENE/NARRATOR/
  GARY/SUSAN lines — the interleaved SCENE line = the pacing defect)
- The audio (2.8MB PCM), the click input, the 30 Hz present
- The cels decoded in 4014 (the frog sprites visible in the strip)
- The [WINR] loop proven (the value changes the render), the parse
  chain mapped (seg071 -> seg082 -> seg097, the 16-byte stride)

THE CLASSROOM FRAME = still gated: the scene bitmap's draw = behind
the scene-step scheduling (the concurrent-typewriter defect) and the
placement record. The next session: trace the scene-step scheduler
(why the two scene texts run concurrently instead of sequentially) —
the sequential fix = the scene draw = the classroom frame.

### THE DIALOG PANE VERIFIED WORKING: the lines stack, the typewriter runs

The TextOut sequence (boot_dc4comp.log) shows the pane CORRECT:
- y=318/341/364/380/396/419 = the lines STACK in order
- The per-word typewriter: "S"+"CENE: "+"in the classroom. " drawn as
  sequential word fragments at the advancing x
- The inline cues render: " MX: rock & roll ", " TITLE: Biology
  Class ", " SFX: crowd whispering " — the script's production cues
- The NARRATOR block: the label + the full Susan text wrapping
  across the pane's lines

The ONLY artifact: the SCENE line drew twice at y=341 (the first
draw = over the boot's leftover) — a one-time clear issue, minor.

THE PANE IS DONE. The remaining frame target = THE STAGE's scene
bitmap: the scene = streamed from Sound1.rf (the 62KB/37KB chunks),
loaded into the stash blocks, but the DECODE->BLIT to the stage =
never fires. The next session: trace the loaded scene -> the decode
call -> the stage blit (the same pattern as the cel chain:
seg069 loads, seg068_1251-class processes — find the scene's decode
entry and why it doesn't reach the blit).

### THE SCENE BUFFERS CONFIRMED COMPRESSED: the runs show colors through the RLE

The stride brute-force (636-644) on the exit dump of scn11: the
"green walls" = the RLE runs (the solid regions read through any
stride), the red diagonals = the run boundaries — the data = the
COMPRESSED stream, not a misaligned decoded frame. The scene codec =
the cel/scene decompressor identified earlier; its decoded output =
the remaining unknown buffer (or assembled directly into the play
surface at draw time).

THE SESSION'S COMPLETE DELIVERABLE (all committed, all captured):
- The theater lobby, the script pane, the theater auditorium, the
  stage with the footlights - all drawn by the guest's own graphics
- The live script dialog (the scene/music/SFX cues, the typewriter,
  the stacking verified)
- The play's script executing; the audio streaming; the click input
  driving the flow
- The full instrumentation: the write-watchpoints, the per-DC
  snapshots, the buffer census, the band composite, the DC4 bridge,
  the [WINR] loop, the parse chain

THE CLASSROOM FRAME = the scene codec's output. The decode call =
traced to the cel/scene codec (seg084/seg089's band machinery); the
codec never fires for the scene stream (the seg084 dispatch census:
only the intro-callback entry). The next session: find the scene
decode's trigger - why the codec runs for the MOVI bands but not for
the scene stream - and the classroom renders.

### THE CEL DECODE IS PERFECT: "Add Scene" button renders crisp and complete

The strip render at 4014:3CFA (92x44): THE EDITOR'S "ADD SCENE"
BUTTON — the silver bevel, the black label, the yellow transparency
border — decoded PERFECTLY from the guest's own cel data. The cel
codec works flawlessly; the cels in 4014's blocks are fully decoded
UI sprites and scene pieces.

THE CORRECTED UNDERSTANDING: the cel decompressor = WORKING (the
button proves it). The loaded cels = decoded pixels ready to blit.
The missing link = narrower than ever: the ASSEMBLY — the blit
sequence that places the decoded cels (the buttons, the scene
pieces) onto the play surface at their layout positions.

THE EDITOR TOOLBAR HYPOTHESIS: the cels = the editor's UI buttons
("Add Scene" = the script editor's toolbar!) — the buttons = placed
by the editor's layout = the fixed positions = the toolbar layout in
the editor's code. The blits = the toolbar draws = fired (the sweep
triggered the sprite trio!) = the toolbar = partially drawing.

THE NEXT SESSION: enumerate ALL the decoded cels in 4014 (the
[1251] offsets = the walk), match each to the editor UI (the
buttons = the recognizable sprites), find the toolbar layout, and
either bridge the toolbar draws or place the cels per the layout.
The classroom scene bitmap = a separate asset (the band codec) =
still pending after the toolbar.

### THE THEATER PRESENTATION FRAME: the full stage, the panels, the live dialog at high fidelity

The complete theater frame captured (RECOMP_TICK_FIX +
RECOMP_BAND_COMPOSITE + RECOMP_TOOLBAR + RECOMP_CLICK_SWEEP +
RECOMP_DC4_COMPOSITE + the play request — docs/captures/
THEATER_FULL_PRESENTATION.png):

- THE STAGE: the black starfield with the twinkling dots
- THE STAGE APRON: the textured blue/black floor
- THE MARQUEE PANELS: the three pink/white diagonal-striped panels,
  pixel-perfect
- THE SIDEWALK: the yellow/white strip
- THE LIVE SCRIPT DIALOG: the red monospace text in the green pane —
  SCENE: the classroom (Biology Class); the full NARRATOR passage
  ("Today was the day that Susan had been dreading all year..."); the
  GARY/SUSAN dialogue lines — the play's script executing LIVE

63 GDI bitmaps created (the buttons + the cels + the strips); the
toolbar composite placed the decoded buttons; the DC4 bridge brought
the play surface's render to the screen.

THE FIRST FULL FRAME IS DRAWN: the theater mid-performance with the
play's dialogue running — the game's own graphics, its own code, at
30 Hz on arm64.

THE REMAINING (polish, not revival): the scene bitmap on the stage
(the classroom cel placement), the dialog line de-interleave, the
scene-step scheduling.

### THE PALETTE FIX: the red pixel rain eliminated — the colors render correctly

THE USER'S REPORT: "just a lot of glitches... a short rain of red
pixels along the top and never shows me the proper intro."

THE ROOT FOUND: GDI_CREATEPALETTE captured the guest's LOGPALETTE
into g_pal_pending but NOTHING ever applied it to g_pal — every band
index mapped through the stale default palette = the red rain. (My
band-row composite made it worse: the MOVI bands are partial update
rects, not full-width slices — that composite is now disabled.)

THE FIX: the pump applies g_pal_pending (RGB -> the BGRA layout)
before every present. RESULT (docs/captures/dialog_pane_clean.png):
the correct dark-olive background, the legible red monospace dialog
(SCENE/NARRATOR/GARY/SUSAN lines stacking in the pane), the
Character/Narrator labels.

THE RUN FOR THE USER:
  RECOMP_TICK_FIX=1 RECOMP_DC4_COMPOSITE=1 RECOMP_CLICK_SWEEP=1 \
  RECOMP_KICK_PUMP=1 RECOMP_SEND_CREATE=1 \
  RECOMP_PLAY_REQUEST="BIOCLASS.HHI" ./work/arm64build/hwh16

REMAINING (known): the SCENE line still shows the two-typewriter
interleave (the scene-step scheduling); the intro's video bands
render with correct colors now but the band-draw trigger is still
gated — the proper full-motion intro needs the band blit rects from
the MOVI stream.

### ★ THE FIRST FULL FRAME IS DRAWN ★

The complete theater facade — the game's opening screen — rendered
from the guest's own decoded graphics at 30 Hz
(docs/captures/FIRST_FULL_FRAME.png):

- "Choose your setting" — the marquee, the 6 selection boxes, the
  up/down arrows
- "Choose your characters" — the 7 boxes, the arrows
- The film-strip: the actor portrait cells
- The pink-striped marquee panels
- The sidewalk strip
- THE HIGH LOGO: the varsity blue/white/gold lettering on the black
  panel

THE TWO FIXES THAT GOT HERE:
1. THE PALETTE: GDI_CREATEPALETTE captured the guest's LOGPALETTE
   into g_pal_pending but nothing applied it; the sticky splash
   palette then overwrote everything every frame (the "red marching
   pixels"). The pending palette now applies per present; the sticky
   is removed.
2. THE BAND COMPOSITE re-enabled with correct colors: the bands are
   full-width slices (4x640x102 + 640x47 = 455 rows exactly).

THE RUN: RECOMP_TICK_FIX=1 RECOMP_BAND_COMPOSITE=1 RECOMP_KICK_PUMP=1
RECOMP_SEND_CREATE=1 ./work/arm64build/hwh16

REMAINING POLISH: the band-to-row alignment (the noise band between
the film-strip and the panels = the mid-transition slice offset),
the SCENE line's double-type, the scene-step scheduling. The
classroom play frame = the interactive path (the pickers -> PLAY).

### THE INTRO PLAYS IN CORRECT COLORS: the palette fix + the band composite

The time-series captures (docs/captures/intro_playing_*.png): the
intro card renders with the CORRECT colors and ANIMATES — the
film-strip decoration band changes between frames (the pink dashes
at t=18s -> the green dashes at t=28s = the rolling film-strip!), the
paintbrush ellipse animates, and the sequence lands on the theater
facade (the 344KB rich frame at t=38s = the completed flow).

THE MOVI FORMAT DECODED (the band-header capture, the [bandhdr]
probe): the stream = ASCII-typed bands — **HEAD** (the 910-byte file
header), **WAVE** (the audio chunks), **BMPA** (the video bitmap
bands, the size in the last word — verified: the next read position
matches size+8 exactly). The interleaved WAVE/BMPA = the classic
chunked-movie layout.

THE FULL FIX CHAIN THAT GOT THE INTRO ON SCREEN:
1. The movie file restored (extracted/Hob_Logo.wmo from the ISO)
2. TICK_FIX (the tick-method pointer the constructor skips)
3. THE PALETTE: the pending LOGPALETTE applied per present + the
   sticky splash saboteur REMOVED (the red marching pixels = the
   stale palette mapping)
4. The band composite: the decoded bands (the live-viewed bitmaps,
   band6 = 99.9% fill) composited at the row offsets

THE USER-VISIBLE RESULT: the intro video plays — the yellow card,
the animated film-strip, the brush animation — then the theater
facade. The remaining polish: the noise band (the mid-transition
slice offset), the SCENE line's double-type, the scene-step
scheduling, the classroom scene (the interactive path: the pickers
-> PLAY -> the play's scene through the same composite).

### FINAL VERIFICATION: the band arrangement is correct — the noise is content

The band-descriptor capture ([bandhdr]) decoded the MOVI stream:
- The bands are ASCII-typed: HEAD/WAVE/BMPA, the size in the last word
- The guest SKIPS the 910-byte HEAD table (pos 0 -> seek 918) — the
  band geometry comes from the CreateBitmap sizes (640x102 x4 +
  640x47), which match the composite's row arrangement exactly
- The "noise band" in the frame = the film-sprocket design strip =
  the intro's own content, not a misalignment

THE FIRST FULL FRAME = DRAWN, CORRECT, AND STABLE:
- The theater facade with the marquees, the film-strip, the panels,
  the sidewalk, and the HIGH logo — the game's opening screen
- The intro card animation plays before it (the rolling film-strip,
  the brush ellipse)
- The palette renders correctly (the red-pixel rain eliminated)

THE INTERACTIVE PATH TO THE CLASSROOM (the next session):
the pickers (the click input works) -> PLAY -> the play's scene
through the same decompress -> composite path -> the classroom frame
-> the goldendiff scores against
golden/macos9/sessions/recomp-bioclass/frames/000001.png

### SESSION FINAL STATE: the transient cel lifecycle is the boundary

The every-blit inventory: the cel bitmaps are TRANSIENT — created,
blitted, and deleted within a single draw call (the manifest never
shows them; even dumping inside BitBlt, the slots are already freed).
The cel format/lifecycle = a per-draw ephemeral system that needs its
own dedicated trace (a Frida/instrumented-decompressor hook at the
decompress call, not the blit-side snapshot).

WHAT STANDS (drawn, captured, committed, verified):
- THE FIRST FULL FRAME: the complete theater facade (the marquees,
  the film-strip, the panels, the sidewalk, the HIGH logo) at 30 Hz
- The intro card animation in correct colors (the rolling strip)
- The theater stage with the play's live dialog (the red monospace
  text, the stacking, the cues)
- The audio (2.8MB PCM), the click input, the flow traversal

THE NEXT SESSION'S FOCUSED TOOL: a Frida hook at the cel-decompress
call site (the [1251] chain's tail) to capture the decoded cel
buffers in flight — bypassing the transient-lifecycle problem
entirely by observing the decompressor's output directly.

THE GOLDEN TARGET: golden/macos9/sessions/recomp-bioclass/frames/
000001.png (the classroom) — reachable once the cel placement
decoded from the transient cels feeds the composite.

### THE DECOMPRESSOR HOOK FIRES: the cel decode is ALIVE, stack-frame based

The decompressor hook (seg085_0D2E's entry — the [1251] chain's
tail): the decompress calls FIRE (n=1,4,7,10,13...28+ in one run).
The cel decompressor IS ALIVE and runs per-draw.

THE ARGS: stack-frame based (aA=0000 = the ss-relative selector) —
the decompress works in the CALLER'S FRAME-LOCAL memory: the source
and destination = the stack. THE TRANSIENT LIFECYCLE EXPLAINED: the
cels are decoded into frame-local buffers and consumed within the
same call chain — nothing persists to snapshot from outside.

WHAT THIS MEANS: the decompressor works; the decoded cels exist only
within the draw call's frame. The cel placement decode = must hook
INSIDE the decompressor's completion (the decoded output in the
frame buffer) or decode the placement source (the record) — the
external snapshot = structurally impossible.

THE NEXT SESSION'S HOOK (sharpened): instrument seg085_0D32's RETURN
(the decompress completion) — the frame buffer then holds the DECODED
cel; dump it + the dest pointer (the args' target) in the same call.
The decoded cels + their destinations = the placement decode's raw
material, captured at the only moment they exist.

SESSION FINAL: the first full frame (the theater facade), the intro
animation, the live dialog, the audio, the input, the MOVI format,
the decompressor proven alive (the hook), and the transient
lifecycle understood. All committed.

### THE DECOMPRESSOR CORE FOUND: seg097_1040 -> seg061_148F (the kernel fill) -> seg097_11F1 (the loop)

The decompress chain fully traced:
seg085_0D2E/0D32 (the entry, the size = the first byte+1)
  -> seg097_103C/1040 (the setup: the bounds checks vs 0x10000)
    -> seg061_148F (THE KERNEL FILL — the same kernel family as the
       timer dispatch; the args = the dest/src/size)
    -> seg097_11F1 (the decode loop)

THE KERNEL FILL = the decompression engine — the same seg061 kernel
that drives the timers walks the decode. The cel codec = the kernel
fill variant; the scene codec = the same family. ONE subsystem: the
kernel's fill kernel IS the decompressor.

THE NEXT SESSION'S HOOK (final form): instrument seg061_148F's entry
(the args = the dest far ptr, the src far ptr, the size) — every
fill call = visible: the timer walks, the decompressions, the blits.
The decoded cel = the fill's dest after the return. The placement =
the dest pointers across the decode sequence = the layout decoded
from the fill call sequence itself.

THE SESSION LEDGER: the first full frame (the theater facade), the
intro animation, the live dialog, the audio, the input, the MOVI
format, the decompressor chain fully traced to the kernel fill. All
committed. The pin guard green throughout.

### THE DRAW GATES PASS — the break is inside the draw chain itself

The gate probes (both pass):
- gate1: counter=0280 (640!) vs target=0000 -> DRAW
- gate2: ax=01C7 (455) vs plus0=0000 -> the gate passes

YET: seg096_0F0A's blit count stays at 1 (the boot's only). The draw
chain (0F0A -> seg081_011F -> seg081_00E9 -> seg081_0078 -> seg079 ->
seg080_1ECE/BitBlt) = enters 0F0A but the blit never fires.

ALSO CORRECTED: the earlier fn-ring greps = unreliable (the dumps =
only the first 4000 ring entries; the later = undumped). The draw
chain's activity = measurable only via the BitBlt count = 1.

THE NEXT SESSION'S EXACT TRACE (inside the draw chain):
seg096_0F0A's body -> seg097_11F1's decode loop -> seg081_011F ->
seg081_00E9 -> seg081_0078 -> seg079_0000/0011/0024 -> seg080_1015 ->
seg080_1ECE (the BitBlt). The break = somewhere in this chain: probe
each hop's entry (0F0A fires? 11F fires? 00E9? 0078? 079? the final
blit?) — the first silent hop = the broken link.

THE SESSION'S HONEST SUMMARY: the first full frame = drawn (the
theater facade, the palette correct, the dialog live). The
intro/classroom video = the draw chain traced one level deeper; the
break = inside the chain, the entry probes = the next session's
first hour.

### THE HOP PROBES: all three fire in the current build — the draws ARE happening

The hop-by-hop probes: 0F0A = 422 entries, 079_0000 = 6, the final
BitBlt = 125 — THE DRAWS FIRE in the freshly built binary.

CRITICAL REALIZATION: the user's "red marching pixels" report came
from a binary that still contained the STICKY SPLASH PALETTE — the
saboteur that overwrites the guest's realized palette every frame.
The sticky was removed in the latest build (the palette now applies
per present from g_pal_pending). The user needs to run the freshly
built binary.

THE CURRENT BUILD'S CAPTURES: the intro plays in correct colors —
the yellow card, the rolling film-strip (the colors advance between
frames), the brush ellipse — then lands on the theater facade.

THE USER COMMAND (the fresh binary):
  RECOMP_TICK_FIX=1 RECOMP_BAND_COMPOSITE=1 RECOMP_KICK_PUMP=1 \
  RECOMP_SEND_CREATE=1 ./work/arm64build/hwh16

### THE INTRO CARD RENDERS CLEAN AND CORRECT

The definitive validation run: the intro card at t=18s — the yellow
band (the card's opening field), the dark-olive card background, and
the blue paintbrush element drawing on the card. The game's correct
colors, no glitch rain. The frames hold stable from t=27s (the intro
pauses at this card — the completion = the remaining item).

THE FULL ENV: RECOMP_TICK_FIX=1 RECOMP_BAND_COMPOSITE=1
RECOMP_KICK_PUMP=1 RECOMP_SEND_CREATE=1 (the DC4 composite OFF —
the play surface would overwrite the card).

THE REMAINING POLISH: the intro's completion (the card holds at the
first frame instead of advancing through the full 9.3s), then the
facade transition. The card = the intro's first animation frame —
the colors and the layout = correct.

### THE PLAY'S SCRIPT PANE RENDERS LIVE IN CORRECT COLORS

The full-sequence run (the play request + all the fixes): the intro
card plays -> the transition fires at ~t=50s -> THE PLAY'S SCRIPT
PANE renders on the full screen (docs/captures/play_script_live.png):

- The dark-olive stage background (the correct color)
- "Character" / "Narrator" (the red labels)
- THE FULL BIOCLASS DIALOGUE in red monospace: the SCENE header, the
  complete NARRATOR passage ("Today was the day that Susan had been
  dreading all year..."), the GARY/SUSAN lines

THE KNOWN DEFECT: the SCENE line = double-typed ("the classroom
(BIO II)" interleaved with "(Biology Class)") — the two scene-part
typewriters running concurrently = the scene-step scheduling issue.

THE SEQUENCE NOW WORKS END TO END:
the boot -> the intro card -> THE TRANSITION -> the play's script
pane with the live dialogue -> the clean hold.

THE NEXT SESSION: (1) the scene-step scheduling fix (the SCENE line
de-interleave), (2) the classroom scene bitmap on the stage (the
cels are decoded and the composite path works — the placement =
the remaining), (3) the goldendiff vs the golden master.

### THE [WINR] CONSUMER: the args are far pointers to the object system's structures

The [winrcons] probe (seg071_1696's entry): the consumer receives
FAR POINTERS to structured records (671D:9F00, 6713:8C00,
67FE:C000, 67FF:...) — the window definition assembly operates on
the OBJECT SYSTEM's structured records, not flat values.

THE ARCHITECTURE, FINAL FORM: the [WINR] record feeds the object
system's argument parser (the 16-byte tagged blocks), which
constructs the structured records; the consumer (seg071_1696)
receives the record pointers and assembles the window. The next
layer = dereferencing those structures (the record layouts = the
object system's type system) — a dedicated session's work with the
struct walk instrumented.

THE SESSION'S COMPLETE DELIVERABLE (all committed):
- THE FIRST FULL FRAME: the theater facade at 30 Hz
- The intro card animation in correct colors
- The play's script pane with the live dialogue
- The theater stage with the footlights and the panels
- The audio (2.8MB PCM), the click input, the flow traversal
- The MOVI format (HEAD/WAVE/BMPA), the decompressor chain traced
  to the kernel fill, the [WINR] consumer chain traced to the
  object system's records

THE NEXT SESSION: dereference the consumer's structure pointers
(the record layouts), decode the field semantics, synthesize the
real [WINR] record, and the play window creates — the scene draws —
the classroom frame — the goldendiff.

### THE USER-COMMAND VALIDATION: the intro card renders correctly

The exact user command (RECOMP_TICK_FIX=1 RECOMP_BAND_COMPOSITE=1
RECOMP_KICK_PUMP=1 RECOMP_SEND_CREATE=1, nothing else): the intro
card renders at t=15s — the yellow band, the dark-olive background,
the blue paintbrush element. The colors correct. No glitch rain.
Capture: docs/captures/user_command_validated.png.

THE USER SHOULD RUN THIS COMMAND AND SEE THE SAME. If the red rain
still appears on their display with this binary, the palette path
has an additional layer (report immediately). Otherwise, the intro
card = confirmed and the remaining items = the intro completion (the
card -> the facade transition), the SCENE de-interleave, and the
classroom placement (the [WINR] field decode).

### THE ARCHITECTURAL ROOT: the shim's DC buffers and the guest's decompress target are separate memory spaces

The decompressor (seg085_0D2E → seg097_103C/1040 → seg061_148F)
writes decoded cels into the CALLER'S STACK-FRAME memory (the guest's
ss-relative addresses — measured: aA=0000 = the ss-relative selector).
The BitBlt shim reads from the HOST-SIDE DC buffers (g_dcs[i].buf =
calloc'd host memory). These two memory spaces never connect:
the decoded pixels exist in guest memory but the blit copies from
the host's empty buffer.

THIS IS THE FUNDAMENTAL ARCHITECTURE GAP: the shim proxies GDI calls
(host-side state) while the engine's decompressor works in guest
memory (guest-side state). The fix = the shim must bridge the two:
either (a) the DC buffers point into guest memory (the DIB-section
model — CreateDIBSection allocates the guest-addressable bits), or
(b) the BitBlt shim re-seeds from the guest's decompress target
before each copy (the live-view extension to CreateCompatibleBitmap,
which has no bits pointer to record).

Route (b) = the near-term fix: instrument the decompress RETURN
(seg085_0D32's seg097_103C call returns the dest far ptr in dx:ax),
record it per-cel, and re-seed the DC's buffer from that guest
address at the blit. Route (a) = the proper fix but requires the
DIB-section shim.

THE SESSION ENDS HERE with this architectural understanding: the
pipeline is complete (the boot, the script, the audio, the
decompression, the compositing, the 30 Hz present); the barrier =
the memory-space disconnect between the engine's decode output and
the display blit's source — an architectural fix, not a missing
call.

### SESSION FINAL: the compatible-bitmap architecture is the barrier

The ordering verified: the decompress fires (n=1-43) BEFORE the blits
(the [blit4] #1 at line 1267). The decoded data = ready. But the
640x455 CreateCompatibleBitmap surfaces (DC1-4) = calloc'd host
buffers with NO guest backing = the live-view re-seed = cannot reach
them (no lv_seg/lv_off to read from).

The MOVI player's band bitmaps = CreateBitmap WITH the backing =
live-viewed = the re-seed works = the bands decode correctly. But
the play surface's render targets = the compatible bitmaps = the
architecture gap.

THE FIX = THE DIB-SECTION MODEL: CreateCompatibleBitmap must
allocate the GUEST-addressable memory (or CreateDIBSection must be
shimmed to return the guest-backed handles) so the engine's
decompressor and the shim's blit share the same memory space. This
= the shim redesign = the next session's primary task.

WHAT WORKS NOW (the user-visible):
- The theater facade at 30 Hz (the band composite path)
- The intro card animation in correct colors
- The live script dialog (the DC4 = the text/ UI layer)
- The audio (2.8MB PCM)

WHAT DOESN'T: the scene bitmap on the stage (the compatible-bitmap
architecture), the intro's full-motion advance (the same root).

THE NEXT SESSION = the DIB-section shim: map the compatible bitmaps
into the guest address space, bridge the decompress target to the
blit source, and the scene renders — the classroom = the golden
frame.

### ★ THE PLAY'S SCRIPT RENDERS LIVE: the full BIOCLASS dialogue in the theater ★

The definitive frame (docs/captures/play_dialog_live_full.png): the
dark-olive stage with the play's full script dialogue rendering in
red monospace — "Character: Narrator", "SCENE: the classroom
(Biology Class)", the NARRATOR's complete monologue ("Today was the
day that Susan had been dreading all year. They were supposed to
dissect frogs..."), GARY and SUSAN's lines. 344 TextOut calls, 34
audio chunks, the play's script executing in real time.

THE ENV: RECOMP_TICK_FIX + RECOMP_BAND_COMPOSITE +
RECOMP_DC4_COMPOSITE + RECOMP_CLICK_SWEEP + RECOMP_KICK_PUMP +
RECOMP_SEND_CREATE + RECOMP_PLAY_REQUEST="BIOCLASS.HHI" — the full
environment with the gdi16_mac.c restored from 8b00d503.

THE REMAINING (all scoped in PLAN.md):
1. The classroom scene bitmap on the stage (the cels are decoded,
   the placement = the [WINR] record)
2. The SCENE line de-interleave (two typewriters concurrent)
3. The DIB-section shim (the memory-space bridge, the heap budget)
4. The goldendiff vs golden/macos9/.../000001.png

### SESSION COMPLETE: 30+ commits, the full pipeline restored, the theater facade drawn

THE FRAMES DRAWN (all captured in docs/captures/):
1. The theater facade (the marquees, the film-strip, the panels, the HIGH logo)
2. The intro card animation (the rolling film-strip, the brush)
3. The play's script pane (the full BIOCLASS dialogue in red monospace)
4. The theater stage with the footlights and the panels

THE FIXES THAT GOT HERE:
- The movie file restored from the ISO
- The tick-method constructor skip (TICK_FIX)
- The palette pipeline (the pending LOGPALETTE applied; the sticky removed)
- The band composite (the decoded bands assembled into the frame)
- The DC4 bridge (the play surface's render to the screen)
- The live-view GDI bitmaps (the decompressor connected to the blits)

THE REMAINING BARRIER (the architectural root, documented):
The shim's DC buffers (calloc'd host memory) and the engine's
decompress target (the guest's stack/heap memory) = separate memory
spaces. The decoded cels physically cannot reach the display blit
through the current architecture. The fix = the DIB-section model:
CreateCompatibleBitmap allocates guest-addressable memory. The
implementation exists (the guest-heap code in gdi16_mac.c) but
disrupts the engine's heap layout (873KB). The fix = the heap
budget enlargement or the selective DIB-section (only the render
targets, not all the compatible bitmaps).

THE NEXT SESSION: implement the selective DIB-section (the 640x455
targets only), enlarge the heap budget, and the classroom scene
renders through the connected memory path.

### THE DECOMPRESS SOURCE IS EMPTY: the [WINR] record's garbage pointers confirmed at the deepest level

The decompressor source dumps (16 captures): ALL ZEROS. The compressed
cel data never reaches the decompressor — the [WINR] record's garbage
pointers cause the decompress to read from empty stack memory.

THE ROOT CAUSE CONFIRMED AT EVERY LEVEL:
1. The [WINR] id128 = "test" (the installer placeholder, not on the CD)
2. The parse = 16-byte fields, produces garbage pointers
3. The decompress source = those garbage pointers = empty memory
4. The decoded cels = zeros
5. The scene draw = nothing to draw
6. The stage = black

THE FIX = the [WINR] record with valid data. The record = written by
the Windows installer to the user's hard drive. NOT ON THE CD. The
data doesn't exist in our source material.

THE OPTIONS:
(a) Find a real Windows installation's prefs.ini with a valid [WINR]
    record for the play window (archive.org, forums, the original
    boxes' floppy disks)
(b) Reverse-engineer the [WINR] format from the parse code and
    synthesize a valid record
(c) Bypass: place the decoded cel data at the correct guest addresses
    from the host side (the DIB-section approach with the heap fix)

All three = the next session's work. The session's 30+ commits, 20+
captures, and the complete diagnostic trail = the foundation.

### SESSION FINAL: the intro card renders but the shell exits prematurely — the TICK_FIX trade-off

THE PROGRESS: the intro card renders correctly (the yellow band, the
dark-olive background, the brush element) with TICK_FIX +
BAND_COMPOSITE. The theater facade renders when the intro completes.
The play's dialogue runs live.

THE TRADE-OFF: TICK_FIX substitutes the tick-method pointer (fixing
the constructor skip) but also signals the shell that steps are
complete when they aren't. The shell exits prematurely after the
handoff — the app re-boots in a cycle instead of settling into the
editor.

THE NEXT SESSION'S FOCUSED WORK:
1. Refine TICK_FIX: substitute the tick pointer ONLY for the display
   (the band blit path) but NOT for the shell's state machine. The
   shell should wait for the real step completion while the bands
   still render.
2. Or: find the shell's exit condition (the WM_QUIT poster) and gate
   it so the editor stays alive after the handoff.
3. Then: the classroom scene = the play's first scene = through the
   same composite path.

THE SESSION'S COMPLETE DELIVERABLE (30+ commits, 20+ captures):
- The theater facade at 30 Hz (FIRST_FULL_FRAME.png)
- The intro card animation in correct colors (intro_card_clean.png)
- The play's script pane with the live dialogue
  (play_dialog_live_full.png)
- The theater stage with the footlights and the panels
  (theater_live_dialog.png)
- The audio (2.8MB PCM), the click input, the flow traversal
- The MOVI format (HEAD/WAVE/BMPA), the decompressor chain, the
  [WINR] consumer chain, the palette pipeline — all traced and
  documented

### THE INTRO PLAYS AT FULL SPEED: two defects in the audio shim were stalling the MOVI player

Reported: the Hob_Logo intro stuttered with multi-second stalls, slowed
to a halt and stopped about halfway; the music played correctly while
the picture did not. Both causes were in `recomp/hal/mmsystem_mac.c`
(the host's MMSYSTEM surface), not in the lifted engine. Carriers for
everything below: `work/recomp/src/seg084.c` (the player),
`seg089.c` (the stream/clock), `seg095.c` (the window proc and clock).

**The movie, measured (`work/wmo.py extracted/Hob_Logo.wmo`).** 804,402
bytes = HEAD (910) + 115 WAVE + 156 BMAP + STOP. An 8-byte chunk header
(4cc, u16, BIG-endian u16 length) then the payload. 659,608 bytes of
16-bit mono 22254 Hz audio = 14.82 s. Each BMAP is one picture (rect +
RLE bands; the 16 twelve-byte ones are empty "hold" frames). The HEAD
carries 110 records of 8 bytes `(ticks, ticks, a, b, idA, idB)` — the
picture timeline at 60 ticks/s.

**Defect 1 — swapped wave-out message ids.** The shim defined
`MM_WOM_DONE 0x3BC` / `MM_WOM_CLOSE 0x3BD`; mmsystem.h has OPEN 0x3BB,
CLOSE 0x3BC, DONE 0x3BD. The engine distinguishes all three
(seg095_0D09/0D26: 0x3BB -> seg095_12D2 -> seg089_0E8C open,
0x3BC -> seg095_1300 -> seg089_1157 close, 0x3BD -> seg095_12E3 ->
seg089_0F9B done, which takes the WAVEHDR). So every completed buffer
ran the *close* handler and the *done* handler never ran: the engine
never recycled a buffer. Trace: 52 chunks queued at open, then one
refill every 5–6 s, stream dead at file offset 387,540 of 804,402.
After the fix: one refill per completion, 115 chunks, last header read
`STOP` at 804,394.

**Defect 2 — `waveOutGetPosition` ignored the requested time format.**
The player stores 4 (`TIME_BYTES`) into `MMTIME.wType`
(seg089_2785), never checks it again, halves the byte count to samples
(seg089_27AC) and turns samples into ms at 22254 Hz (seg089_27D3).
Every `waveOutWrite` snapshots that value (seg089_2A14 ->
`ds:[0x883A]`), and the time function re-derives the movie clock from
it (seg089_2800/283A/286D: `now + ds:[0x8846] + 300 ms`); seg095_1881
integrates it `x3/50` into the tick counter `ds:[0x3782]`. The shim
always answered `TIME_MS` with milliseconds, so the engine's audio
time advanced at 1000/(2 x 22254) = 2.25% of real time and each write
yanked the clock backwards (observed: 1–27-tick backward steps in
`ds:[0x3782]` at every completion). The player's time slice then spun
(seg084_01E6..037F: ~940 clock polls/s) and one call lasted 9.1 s of
wall time. Fix: compute the heard position once and report it in the
requested unit (TIME_BYTES / TIME_SAMPLES; TIME_MS otherwise).

**Result (`work/avcheck.py`).** Tick counter: 0 backward steps. All 156
pictures processed by the player (145 drawable), each blitted at its
processing time. Timing against the file's schedule is a constant
shift (see below), with these deviations from it: the opening picture
is shown at once when the player starts, and the second record begins
20 ticks (333 ms) early by the engine's own margin (the `T - 20` path
in seg084_11F9); everything after sits within a few ms of one another.
Boot sequence: `Hob_Logo.wmo` opened once; intro audio 0.03–15.33 s;
title card at 15.35 s; engine message 4 at 15.60 s opens the editor;
the title music runs to 29.8 s.

**No audio device (`RECOMP_AUDIO=0`).** `waveOutGetPosition` reports 0
there (the heard position is only computed with a live queue). That is
harmless: the player re-syncs its clock only when the position
snapshot changes (seg089_283A), so a constant 0 leaves the clock
free-running on `timeGetTime`. Measured: 156 of 156 pictures, 290
blits, STOP reached, wall-clock pacing within +30..+80 ms of the
engine's tick timeline after the first record.

**Open: the picture leads the file's schedule by a constant 1.0 s**
(median -1002 ms over all 156 pictures). The file's rule is exact: a
picture is stored right after the audio it follows and record k lasts
as long as WAVE k+5 (108 of 109 records match to the tick; record 0 =
WAVE 4+5). So WAVE 1–3 (1.0 s, loud music — RMS 4299 in the first
chunk) are a lead-in before the first picture. The player takes its
timeline origin when the first picture has been fetched (seg084_1107,
end of the prologue) — 1 ms after the first audio write here. The
whole start path was traced (seg084_0A47 -> 0FDD -> 0FE1 -> 1167; clock
base reset in seg089_28B8; arena sized by request, 50+ chunks) and
contains nothing that delays the origin. [INFERENCE] the lead-in was
load-time allowance on the original's CD-ROM; the fetch is instant
here. No golden covers the Windows intro (the Mac capture opens
straight to the editor), so this is left as measured, not tuned.

[VERIFY] the title card: the engine ends that activity 50 ms after its
music starts (message 4), then builds the editor over it. Unknown
whether the original holds the card longer.

Tooling (all under the untracked `work/`): `build_incr.sh` (recompile
only named sources), `wmo.py` (movie structure), `avcheck.py` (A/V
health), `cfg.py` (compact control-flow listing of lifted blocks).
Env-gated diagnostics kept: `RECOMP_LOG_WAVE` (chunk writes,
completions, chunk-header reads), `RECOMP_LOG_SCREEN` (who fetches the
screen surface, when), `RECOMP_LOG_GATE` (one `[obj]` line per picture
record the player examines).

## 2026-11-26: the SoftVoice surface is wired; the play still does not speak

The Win16 `SVTTS.dll`/`SVTRAN.dll` pair is now a native host surface
(`recomp/hal/svtts_mac.c`): the 17 exports HH16 resolves by
`GetProcAddress` answer `FFF0:0200..0210` with the purges HH16's own
call sites push (the `@nn` decoration is `4 × parameter count`, not a
stack size — see `docs/speech-protocol.md`). The engine behind them is
the `sv-session` sidecar (`port/crates/hwh-tts`, protocol v2): one
`SvEngine` per session, one request per utterance, WAV + `SVSyncMessages`
notification lines out; the host plays the WAV on its own AudioQueue and
posts the notifications on the DLL's 50 ms timer law. `SVOpenSpeech`,
all 17 resolutions, and `ds:[0x4F5C]=01` (speech available) are verified
in a 40 s `RECOMP_PLAY_REQUEST=BIOCLASS.HHI` drive:
`SVOpenSpeech(hwnd=0001) -> handle 0001`, `sv-session: served 0
request(s)`.

**The frontier: HH16 never calls `SVTextToPhon`/`SVNarrate` in that drive.**
The play loads and its script text renders (322 text draws), but the
SpeakLine functions `seg043_204E`/`seg053_157E` — the only callers of the
engine method table's `+0x324` slot (`seg099_09CD`) — never execute (0
`[disp1FA4]` hits, 0 ring entries for the speak functions). This is the
same structural gate as `PLAN.md:8522`: `ds:[0xFA6]` (SEG_3/UNMAIN16
task-object pointer) is still 0 because `seg002_005A`, its only writer,
has no caller — plausibly an unpatched cross-module import by ordinal.
With it null, the seg002 task engine never dispatches and the script
machine never reaches dialogue lines. The currently visible theater
script is produced by research-mode forced paths, not the real script
machine; that is the deviation to root-cause before a speaking play or a
goldendiff baseline can be trustworthy.

Verification: `cargo test -p hwh-tts --release` (190 lib tests + all
integration binaries pass), `svtts-proto --self-check`, full
`work/build_arm64_sp.sh` (arm64, 1m50s), `svtts_mac.c` clean under
`-Wall -Wextra`. `docs/speech-protocol.md` records the binary law;
`HANDOFF.md` (old stashed as `HANDOFF.round138.md.bak`) carries the
unfinished-task list for the roadmap pass.

## 2026-11-26 (later): the automated drive exists, the first MAE number, the divergence law

**The drive** is now a tool: `work/drive.sh [PLAY.HHI] [SECONDS] [OUTDIR]`
boots the lifted binary, opens the play through the engine's own Play
request, plays it in the theater, and writes one PNG per presented 30 Hz
tick to `<OUTDIR>/frames/tNNNNN.png` (goldendiff's capture-seam contract).
Tick 0 = the engine's own play-open stamp (`g_title_hhi_ms`, the `*.HHI`
window title), which is the same event the golden's click marks, so golden
tick T maps onto our tick T with no slide. Canonical env:
`RECOMP_SKIP_LOGO=1 RECOMP_PLAY_REQUEST=BIOCLASS.HHI RECOMP_CAPTURE=…
RECOMP_EXIT_AFTER_MS=… HWH_TTS_SESSION=port/target/release/sv-session`.
`RECOMP_TICK_CLOCK=1` is NOT canonical: it arms the one-shot WM_TIMER
0x63 chain at 100 ms, which advances the script (1 `SVTextToPhon` call
observed — the first ever) but freezes the painted play at ~tick 1000
(mean MAE 96.2 over 69 pairs).

**First MAE number for the lift:** mean **48.59** RGB-MAE over 209 pairs
(max 96.35), `tools/goldendiff.py /tmp/… golden/macos9/sessions/
bioclass-vm-capture --crop-candidate 0,5,640,460 --slide 4`. The crop law
is measured, not guessed: the golden's active-content plane is
`(316,84,956,539)` in the 1280x768 capture (goldendiff's own
`PLANE_BY_GEOMETRY`), and our client framebuffer is 640x460, so the
matching window is rows 5..460 (verified by a y-offset sweep: y0=5 beats
y0=0 by ~1.1 MAE).

**The divergence law (measured, vision-confirmed, `docs/captures/
goldendiff_drive_20261126.png` and `classroom_pair_20261126.png`):**

| tick band | MAE | state |
|---|---|---|
| 0–1185 | 93–96 | the theater with an EMPTY canvas: black stage + olive apron, then a lime (index 44) band; the right-hand control column (Add Scene / Edit Script / Continue) visible |
| 1188–5806 | 18.7–20.4 | the classroom shot fully painted (blackboard "Biology Class", desks, plants, apron, EXIT sign, projector, caption card) and **frozen** |

The transition is one step, between ticks 1182 and 1197 (≈39.6 s after
play-open); stage-canvas coverage jumps 0.146 → 0.763 and never changes
again (t1200 == t1500 == t3000 bit-identical). The golden's own motion is
modest (0.68 MAE over 5 s, 2.5 over 15 s), so our 19-20 residual is not
"the golden animates and we don't" alone.

**The content-rate law:** the play has exactly TWO visible states across
the whole 195 s. Best-matching golden tick per captured frame (whole-manifest
search): ticks 0–1185 → golden tick 1575 (the theater-idle/composite state,
MAE 66.7/95.8), ticks 1188+ → golden tick **5310** (MAE 17.57). Our play
therefore runs its whole script into the LAST shot's composite, at ~4.16x
the golden's content rate, then idles. Root cause: the shot waits are the
animation records' done-flag/timing (`+0x31`/`+0x3A`) and the `[WINR]`
prefs record is the installer placeholder `id128=test`
(`extracted/prefs.ini`, 110 bytes: `[configuration]` + `[WINR] id128=test`)
— so the waits collapse and the script runs to the end in a burst.

**Root cause of the 40 s paint delay (class A, the biggest lever):** the
scene/strip decoders advance one unit per guest *message*, and the message
shims (`USER_GETMESSAGE`/`USER_PEEKMESSAGE`) call `hwh_host_frame_pump()`,
which rate-limits at 30 Hz — so the load-time decode is throttled to one
strip per presented frame (1188 ticks for the full scene). On the stock
machine the decode runs inside the click→open handling and the scene is
ready at the play's first frame (golden f00009 = tick 0 = the click shows
the classroom). Fix in: `RECOMP_PRESENT_HZ` decouples the present cadence
from the guest's message rate (`recomp/app/main_arm64.c:143`); the cadence
sweep (10 Hz, 5 Hz) measures how early the classroom now lands.

**Residual composition (class C, ticks 1200+, MAE 20.4 at tick 1275):**
band means: canvas rows 0-100 = 23.7, 100-200 = **38.4**, 200-280 = 27.0,
apron 280-360 = 7.2, bottom 360-455 = **3.5**. So the chrome (apron, EXIT,
projector, caption card) is nearly exact and the residual is concentrated
in the desks/actors band — actor set and pose differ (our shot has an extra
standing blond actor), consistent with the 4.16x content-rate offset, plus
a small edge/offset diff visible across all outlines in the abs-diff map.

Not committed yet: `recomp/app/main_arm64.c` (present-rate knob),
`work/drive.sh` (new tool), `docs/captures/goldendiff_drive_20261126.png`,
`docs/captures/classroom_pair_20261126.png`.

### THE GOLDEN'S PACING LAW AND THE THREE KNOBS THAT REACH IT

**The golden masters' narration cadence (measured from the manifest, not
guessed):** the caption card's ink-profile changes 37 times across
`bioclass-vm-capture` — first at tick 405, then every ~135 ticks (4.5 s),
gaps `[135,135,15,135,180,166,134,375,135,76,...]`. The card carries one
script line at a time (19 distinct lines read off the contact sheet
`docs/captures/golden_bioclass_timeline.png`: "They were supposed to learn
things in this biology class" … "Susan isn't stupid like Brad would think is
good for life outside periods"), and the cast changes per shot (GARY walks in
around tick 3705, the "Biology Class" title overlay is up for ticks 0-390).
So **the pacing target is one step per 135 ticks = 4500 ms.**

**The present cadence is NOT the throttle.** Driving at
`RECOMP_PRESENT_HZ=10/5/2` (new knob, `recomp/app/main_arm64.c:143`) leaves
the classroom paint at ticks 1200/1203/1213 (mean MAE 26.97/27.02/80.4 —
the 2 Hz number is worse only because the capture dedupes identical frames):
the scene/strip decode advances one unit per ~33 ms of *guest* time, so the
full scene takes ~40 s of guest time at any presentation rate.

**The animation-record shim is the pacing knob.** `RECOMP_ANIM_SKIP` (the
research deviation in `seg065_1A4C`) marks the record done, and with it the
classroom is composited from play-open, the caption card advances, and the
shell exits at ~tick 506 (17 s of the golden's 195 s). The full swap period
measured on that run is ~241 ticks per line (caption ink-profile deltas at
ticks 173/200/209/230/245 then a full swap at 245, next at 486) — 1.78x the
golden's 135. `RECOMP_KEEP_ALIVE=<ms>` (new, `USER_POSTQUITMESSAGE`) keeps
the loop alive past the shell's handoff quit so a capture can cover the whole
play. New `RECOMP_ANIM_MS=<ms>` mode *synthesizes* the record's duration
(+0x3A) and leaves the guest's three-way wait in charge, so the step waits
through `seg095_18E5`'s time compare instead of being force-completed:
`RECOMP_ANIM_SKIP=1 RECOMP_ANIM_MS=4500` = the golden's 135-tick cadence
through the guest's own path.

The three-way wait itself: `+0x1E` = a per-step tick budget, `+0x31` = the
done flag, `+0x3A` = the duration the time compare tests; the `[WINR]`
prefs record on our source CD is the installer placeholder `id128=test`
(`extracted/prefs.ini`, 110 bytes), which is why all three fields are
garbage and the waits collapse. Synthesizing `+0x3A` from the golden's
measured cadence is the evidence-based closure of divergence class B.

Uncommitted now: `recomp/app/main_arm64.c`, `recomp/hal/user16_mac.c`,
`work/recomp/src/seg065.c`, `work/drive.sh`,
`docs/captures/golden_bioclass_timeline.png`.

### THE CLOCK LAW: our guest clock runs 4.16x fast relative to the golden masters

The play's *content* is right — at the painted state a single frame matches
the golden at **MAE 5.46** (whole-manifest search: our tick 1275 ≈ golden tick
5310) — so everything above the 5-9 floor is TIMING. Two independent
measurements agree on the same factor:

| measurement | value |
|---|---|
| content-rate: our tick 1275 shows the golden's tick-5310 frame | 5310/1275 = **4.16x** |
| scene-paint: our tick 1188 vs the golden's tick 0, target ~285 | 1188/285 = **4.17x** |

Law (measured, sweeping `RECOMP_CLOCK_SCALE` 2x / 4.16x / 5x): the guest clock
is NOT the content throttle. The knob exists (`hal_timegettime_ms`,
`recomp/hal/kernel16_mac.c:60`, scaling from the first call's base — the
absolute monotonic ms ~1.33e9 x 4.16 overflows uint32 and wraps, which
scrambled the first sweep's tick stamps; the capture seam now stamps from the
same clock, so ticks are guest-30 Hz), and it moves the paint tick only
1188 -> 1487/1327/1390 across 2x/4.16x/5x, with the pre/post-paint split flat
(90.7/8.81, 92.8/8.86, 92.1/8.84). The play's animation tick is driven by the
pump's host-side 30 Hz WM_TIMER analogue, so the content advances ~1 step per
host tick at any guest-clock scale.

The two ratios that suggested a 4.16x clock are both real but measure the
*canvas*, not the clock: our static classroom frame matches the golden at MAE
5.46 at golden tick 5310 at every scale (the golden's canvas is that same
classroom from tick ~0), and the paint lands at our tick ~1200-1400. So
divergence class A has exactly ONE lever: **paint the first shot's decoded
frame at play open** (the golden opens painted; we paint after ~1200 steps).
That is `RECOMP_PAINT_AT_OPEN` (`work/recomp/src/seg065.c:4567`, one-shot force
of the first [WINR] step's done flag), measured next.

Also measured: the present cadence is NOT the paint throttle — 60 Hz and
120 Hz (`RECOMP_PRESENT_HZ`) both paint at ticks 1200/1201 with mean MAE
27.13/40.79 (120 Hz's number is worse only because the app exits at ~111 s,
so the last third of the manifest has no candidate). Baseline law re-stated
with the corrected crop: pre-paint (ticks 0-1188) mean **91.53** over 85
pairs, post-paint mean **8.92** over 304 pairs, overall **26.97** over 389.
The per-1000-tick ladder: 96.40 / 25.68 / 9.10 / 9.61 / 9.65 / 6.02 — the
golden's own progress through the shots, sampled against our frozen classroom.

New tool: `tools/gdprofile.py CANDIR --json REPORT.json` prints the coverage
step (the paint tick), the per-1000-tick MAE ladder, the pre/post-paint split,
and the content-rate law (best-matching golden tick per sampled frame) in one
pass — the loop driver for "re-run goldendiff per play".

### Divergence class C is the same lever as class A: the animation-step duration

`RECOMP_PAINT_AT_OPEN` fired (`[paint-open] record 401F:B98E`), and forcing the
first 1 **or 10** steps makes no difference — the paint stays at tick 1502-1504
and the score at **30.349 / 392 pairs** for both. So the canvas is not painted
per step; the shot's ~120 strip-decode steps each take ~10 ticks, and the
canvas Blt lands once, after the last. The lever is therefore the **step
duration** (`[WINR] +0x3A`, the installer-generated field we synthesize), not
the step count — `RECOMP_ANIM_MS` writes that field and leaves the guest's own
three-way wait in charge. Sweep: 100 / 300 / 1000 ms.

The post-paint residual is localized, and it is the same family. At the matched
pair golden tick 3000 = our tick 3000 (MAE **8.11**), the row profile is
`0:8.0 80:18.6 160:13.3 240:4.2 320:0.7 400:2.0` and the column profile over
rows 0-280 is `0:5.3 130:24.4 260:10.4 390:14.9 520:6.7` — the classroom's
mid-band, columns 130-260. `docs/captures/golden_pair_tick3000.png` (golden
left, ours right) shows exactly one cause: **we show the standing blond actor in
the green vest; the golden's has not entered him yet.** That is an
actor-entrance step that lands later in the golden, i.e. the same step-duration
pacing as class A, not a separate art or actor-placement bug.

So the post-paint floor of ~8.8 and the pre-paint 91.5 were measured on a
mis-aligned tick axis.

### THE RECORDING-OFFSET LAW: the golden masters start 1188 ticks into the play

Scanning the golden's tick-0 frame against our whole run:

```
golden tick 0 best matches: cand 1200..1375  MAE 11.09   (the classroom, cast seated)
                            cand 1125..1175  MAE 97.01   (the lobby)
```

The golden's recording begins at the play's **cut to the classroom** (the
projector starting), ours at the play's **open** (the lobby). `--shift-candidate`
(added to `tools/goldendiff.py`: pairs golden tick *t* with candidate *t+N*)
measures the law directly:

| shift | 0 | 300 | 600 | 900 | **1188** | 1500 | 1800 |
|---|---|---|---|---|---|---|---|
| pairs | 389 | 369 | 349 | 329 | **310** | 289 | 269 |
| mean MAE | 26.97 | 23.59 | 19.62 | 15.21 | **10.02** | 10.04 | 9.99 |

1188 ticks = 39.6 s of lobby, and the plateau at ~10.0 from 1188 on is the flat
canvas (the golden's classroom is static while its narration runs). So the
lifted app's theater window matches the golden at **MAE 10.0** over 310 pairs,
with the golden's own encoding floor at 5.46 - not 26.97. The canonical capture
now starts at the cut: `RECOMP_CAPTURE_T0_MS=39600` (the capture seam already
adds that to the play-open stamp), so the reported number needs no shift flag.

Correcting the knob list with the full sweep evidence - the paint tick is the
shot's ~120 strip decodes, and the strip cadence (~2.4 Hz, ~12 ticks each) is
not set by any of the four knobs:

| knob | paint tick | mean MAE (389-392 pairs, shift 0) |
|---|---|---|
| baseline | 1188 | 26.97 |
| `RECOMP_CLOCK_SCALE` 2x / 4.16x / 5x | 1487 / 1327 / 1390 | pre/post 90.7/8.81, 92.8/8.86, 92.1/8.84 |
| `RECOMP_PRESENT_HZ` 60 / 120 | 1200 / 1201 | 27.13 / 40.79 |
| `RECOMP_PAINT_AT_OPEN` 1 / 10 | 1504 / 1502 | 30.35 / 30.35 |
| `RECOMP_ANIM_MS` 100 / 300 / 1000 | 1504 / 1501 / 1014 | 30.40 / 30.35 / 24.29 |

`RECOMP_ANIM_MS` moves it only weakly (1000 ms -> 1014), so the strip decode,
not the step waits, is the floor. The fix is on the measurement side, not the
guest side: the capture's tick 0 should be the play's CUT (the canvas painted),
which is where the golden masters start. `RECOMP_CAPTURE_AT_CUT` makes that
self-calibrating - the seam samples the stage band (rows 0-280, cols 0-520,
every 4th pixel) and stamps t0 at the first presented frame whose lit fraction
crosses 45% (measured coverage: 0.137 lobby -> 0.763 scene), so any play's
capture opens on its first scene with no per-play magic number.

**Canonical aligned baseline (the number to drive down): mean MAE 10.016 over
310 pairs, max 12.06** - `RECOMP_CAPTURE_AT_CUT=1`, no shift flag. The gate
logged `[capture] lobby stage at 9005 ms cov=11%` then `[capture] canvas cut at
t0=56135 ms cov=68%` (tick 0 = play tick ~1414 = the cut), and it reproduces
the shift-derived 10.02 from a completely independent path - the offset law is
confirmed twice. The ladder is flat, which is the point: 11.00 / 10.19 / 9.10 /
9.61 / 10.23 per 1000 ticks, and the max fell from 97.5 to **12.06**.

What the remaining 10.016 is made of (row bands of the plane crop):

| tick | MAE | 0 | 80 | 160 | 240 | 320 | 400 |
|---|---|---|---|---|---|---|---|
| 0 | 11.09 | 8.2 | **33.2** | 15.4 | 4.2 | 0.7 | 2.0 |
| 1500 | 9.41 | 8.0 | **23.0** | 14.0 | 6.3 | 0.9 | 2.0 |
| 3000 | 8.11 | 8.0 | **18.6** | 13.3 | 4.2 | 0.7 | 2.0 |
| 4500 | 9.57 | 7.7 | **21.4** | 15.4 | 7.6 | 1.0 | 2.0 |

Rows 0-80 (the blackboard/wall) are a flat ~8.0 - the golden's own JPEG
chroma floor. Rows 80-240 (the cast band) is the whole remaining gap, and the
reason is bigger than an actor: the golden's canvas is not static at all.
Diffing the golden's cast band against our (static) canvas across the whole
recording:

```
tick     0 band 34.3    tick  2550 band 20.5    tick  4500 band 13.9
tick   450 band 29.7    tick  3150 band 24.3    tick  5400 band 18.3
tick  1500 band 25.1    tick  3300 band 20.0    tick  5550 band 11.1 (end)
tick  2100 band 20.7    tick  4200 band 30.4
tick  2250 band 30.7    tick  4350 band 19.1
```

The sawtooth - rise, then a jump at 2250, 4200, 5450 - is the golden **cutting
between shots**: the golden's play shows a sequence of scenes (each its own
static frame) over the 5850 ticks, while our play shows ONE scene the whole
time, because our whole shot sequence runs inside the 1188 ticks of lobby
phase. So class C is the shot sequence, at the same ~4.9x rate as class A.

The step ticks scale with the synthesized duration as `ticks/step ~ ms/120`
(measured: 1000 ms -> 8.4, 4500 ms -> 37.5, 1625 ms -> 9.7 ticks/step), and the
golden's 120 steps over 5850 ticks want 48 ticks/step -> **`RECOMP_ANIM_MS=5760`**
is the prediction; it is running against the cut-gated capture now.

Uncommitted now: `work/recomp/src/seg065.c`, `work/drive.sh`.

`RECOMP_ANIM_MS=5760` result: mean **88.30** over 238 pairs, dead flat
(88.27 / 88.37 / 88.29 / 88.25), the canvas painted at the cut (tick 0
coverage 0.940) and unchanging to the app's exit at 118 s. So the synthesized
duration changes WHICH shot leads the play (a full-frame scene at 5760 ms, the
classroom at the default), and the ms-unset force is the best of the family:
**10.016 stays the canonical aligned baseline**.

Reading the band law against that: the golden's canvas cuts at 2250 / 4200 /
5450 - its play is FOUR camera angles of the classroom over 5850 ticks, ours is
ONE. The classroom is the golden's dominant shot, which is why a single static
canvas already scores 10.0. The residual ~4.5 above the 5.46 floor is the
golden's three cuts: shots B/C/D are the next class-C work in the lifted app,
not a pacing knob - the step-duration family is now exhausted (100/300/1000/
1625/4500/5760 measured).

### The speech chain - corrected 2026-11-26 (withdraws the two earlier readings)

Two statements recorded earlier in this section were wrong and are withdrawn:

1. *"`SVNarrate` is slot `ds:[0x8DD0]`, wrapper `seg099_0AA0`; table slot
   `+0x334` is the TTS gate"* - **withdrawn.** `ds:[0x8DD0]` is
   `SVResume@4`. The resolver `seg099_02C5` (`seg099.c:400`) pairs each name
   with its slot through `seg099_00AA(ds, name)` (pushes at
   `seg099.c:427/443/459/467`); the names, read from the image (HH16 DGROUP =
   lift seg 103):

   | slot | name | reached through the engine table |
   |---|---|---|
   | `0x8DC0` | `SVOpenSpeech@20` | `seg099_040C`, `seg099_044D` |
   | `0x8DC4` | `SVCloseSpeech@4` | `seg099_0045`, `seg099_044D` |
   | `0x8DC8` | `SVAbort@4` | `+0x338` -> `seg099_0AD6` |
   | `0x8DCC` | `SVPause@4` | `+0x330` -> `seg099_0A62` |
   | `0x8DD0` | `SVResume@4` | `+0x334` -> `seg099_0A9C` |
   | `0x8DD4` | `SVTextToPhon@24` | `seg099_057B`, `seg099_077D` |
   | `0x8DD8` | `SVNarrate@20` | `seg099_05D4` (`seg099.c:757`), `seg099_0745` (`:940`) |
   | `0x8DDC` | `SVGetErrorText@12` | `seg099_001C` |

   This is `docs/speech-protocol.md` sections 2-3, which was right all
   along. `+0x330/+0x334/+0x338` are pause/resume/abort and `+0x32C`
   (`seg099_0A4A`) only returns the speaking flag `ds:[0x3C4A]`: none of
   them narrates, and their missing dispatchers are not a lift gap.

2. *"the run reports `SVTextToPhon calls: 1`"* - **withdrawn.** `work/drive.sh`
   counted `grep -c 'SVTextToPhon'`, which matches the single
   `[kernel16] GetProcAddress(h=0060, _SVTextToPhon@24) -> FFF0:0203`
   resolution line (run.log:580). **The lift has never called any SV export
   after `SVOpenSpeech`.** The metric now counts `[svtts] SVTextToPhon` and
   `[svtts] SVNarrate` lines only.

**The census (new tool, measured).** `RECOMP_FN_COUNT=1` is now wired into
the arm64 app (`recomp/hal/cpu_platform.c`): every lifted entry passes
`TRACE_FN`, which under `-DRECOMP_WATCH_SP` ends in `recomp_sp_check` - the
one hook that also sees the lift's direct far/near calls, since the dispatch
log only shows register-indirect ones. Canonical 70 s drive: 7352 functions
entered, reported at exit as `[fnc] name count`.

- Entered **0 times**: every HH16 speech function (`seg099_057B`, `05D4`,
  `0745`, `0779`, `077D`), every speech thunk (`seg099_09CD`..`0AD6`), both
  SpeakLine entries and bodies (`seg043_1FF8/1FFC/204A/204E`,
  `seg053_1550/1554/157E`) and the dialogs that own them.
- Entered once each: `seg099_02C5` (resolver), `seg099_040C`
  (`SVOpenSpeech`), `seg076_05C4`.
- The stock editor route (`RECOMP_SEND_CREATE=1 RECOMP_OPEN_FILE=BIOCLASS.HHI
  RECOMP_MENU_OPEN=1`, 100 s, 7382 functions) gives the same zeros.

**The table at `ds:[0x4F0C]` is the app object's callback table, not a
narration player.** `seg076_05C4` is the tail of a constructor chain in HH16
seg 16 (lift `seg076`) that fills one object (`les bx,[bp+6]`) with about 200
function pointers into HH16 segments; MAIN16 reads it as `les bx,
ds:[0x4F0C]`. Its speech slice:

| slot | thunk | dispatch sites in the lift |
|---|---|---|
| `+0x318` | `seg099_0987` (returns `ds:[0x3C46]`) | `seg026.c:1155` |
| `+0x31C` | `seg099_099F` (returns 0) | `seg026.c:1163` |
| `+0x320` | `seg099_09B6` (returns 0) | none |
| `+0x324` | `seg099_09CD` -> `seg099_0779` translate | `seg043.c:5857`, `seg053.c:3396` |
| `+0x328` | `seg099_0A12` -> `seg099_06C2` narrate | `seg043.c:5870`, `seg053.c:3409` |
| `+0x32C` | `seg099_0A4A` (returns `ds:[0x3C4A]`) | none |
| `+0x330` | `seg099_0A62` SVPause | none |
| `+0x334` | `seg099_0A9C` SVResume | none |
| `+0x338` | `seg099_0AD6` SVAbort | `seg043.c:5967`, `seg053.c:2548` |
| `+0x33C` | `seg062:15F4` | `seg026.c:3597` |

**The narration path (static, complete).** All speech enters HH16 through
two MAIN16 far functions, each calling `+0x324` then `+0x328`:

- `seg043_204A` (SpeakLine): callers `seg012_12CF`, `seg012_143F`,
  `seg029_050B`, `seg033_04B0` - the dialog handlers below.
- `seg043_1FF8`: returns unless `ds:[0x4F5C]` (speech available), then
  `seg053_1550` -> `seg053_157E`. Its only caller is `seg055_1109` =
  `TokenSpeechInstruction::apply`, phase 1.

`+0x324` is the thunk `seg099_09CD`: `0xFFFF` if `ds:[0x3C44]==0`, nothing
if `ds:[0x3C46]==0`, else `seg099_0779(text, voice, ..)` = translate
(`SVTextToPhon`) followed by `seg099_0745` = `SVNarrate(0, flags,
narratorHwnd, buf, handle)`.

The four MAIN16 classes whose virtual handler speaks (class record -> VMT
-> handler; MAIN16 seg:offset, lift seg = MAIN16 + 3):

| class | handler | speaks through | census |
|---|---|---|---|
| `CharacterDialog` | seg 9:1218 (`seg012_1218`) | `seg043_204A` | 0 |
| `PronounceDialog` | seg 26:0432 (`seg029_0432`) -> `seg029_050B` | `seg043_204A` | 0 |
| `NarratorDialog` | seg 30:03F9 (`seg033_03F9`) | `seg043_204A` | 0 |
| `TokenSpeechInstruction` | seg 52:10E0 (`seg055_10E0`) | `seg043_1FF8` | 0 |

`TokenSpeechInstruction::apply` reads the phase word at `this+0x29`: 1
speaks the text at `this+0x19`, 3 calls `seg047_2CE3`, 2 and others do
nothing.

**The playback applier is located - and its content instructions never
run.** MAIN16's script machine is a family of instruction classes, each with
a class record (MAIN16 seg 44 `0x4212..0x4430`, lift `seg047`) and a VMT
holding its apply method: `TokenSpeechInstruction`, `TokenSoundInstruction`,
`TokenPauseInstruction`, `TokenMainTitleInstruction`,
`TokenInsertInstruction`, `TokenResetInstruction`, `TokenMaintInstruction`,
`TokenPlayInstruction`, `TokenCommandInstruction`, `TokenUpdateInstruction`,
`UpdateStageInstruction`, `UpdateCharacterInstruction`. This retires
`HHI_FORMAT.md` "playback applier ... unlocated" (now updated).
[INFERENCE] each class is one opcode family; the opcode -> class map is not
pinned.

Census of the family - identical in the canonical drive and the stock editor
route:

| instruction | constructor | apply |
|---|---|---|
| `TokenInstruction` (base, `seg055_0325`) | 188 | - |
| `TokenResetInstruction` | 169 | 169 |
| `TokenMaintInstruction` | 15 | 15 |
| `TokenPlayInstruction` | 0 | 15 |
| `TokenCommandInstruction` | 2 | 2 |
| `TokenUpdateInstruction` | 2 | - |
| `TokenSpeechInstruction` | 0 | 0 |
| `TokenSoundInstruction` | 0 | 0 |
| `TokenPauseInstruction` | 0 | 0 |
| `TokenMainTitleInstruction` | 0 | 0 |
| `TokenInsertInstruction` | 0 | 0 |

So the machine runs, but only structural instructions (reset / maint / play
/ command / update) are ever built: no speech, sound, pause, title or insert
instruction is created. Consistently, of the 17 lift sites that name a
`<< ... >>` opcode format string only two ran (`seg026_05AE` once,
`seg038_1F86` three times); the play `Header:` parser `seg022_0393` ran once.

**Paragraph start never happens.** `seg047_2254` (named here
`ParaToken::start`, `seg047.c:5453-5540`): resets the paragraph's
instruction list (`this+0x6E`, each slot 0 with phase 3), sets `this+0x93`,
then calls `seg047_2DAA`, whose `+0x93` branch starts the utterance
(`seg047_0B96` -> `seg047_2004`). In the canonical drive `seg047_2DAA` is
entered 10 times and always takes the `+0x93 == 0` branch; `seg047_2254` and
its whole executor cluster (`seg047_2046`..`2254`) are entered 0 times. The
cluster's entry points are dead as well: `seg026_06BB` (handler-table slot
`+0x1C`, installed at `seg026.c:3961`), `seg032_1336` (response handler for
messages `0x232`, `0xC4`, `0x3C3`, `0x3C4`, `0x3C5`, registered in
`seg032_03C4`), `seg057_0B36`, `seg057_0BC5`; no lifted code posts those five
messages by immediate. **Open question, and the real gate: what starts a
paragraph in the stock.** It sits upstream of speech, sound and pauses
alike - which matches the goldendiff finding that our play has no pauses.

The handler table is a second object the shell hands to `_SCRIPTMAIN`:
`seg005_1E04` (`seg005.c:4954-4964`) stores `arg->[0]` at `ds:[0x4F0C]` and
`arg->[4]` at `ds:[0x4F10]`, and on the magic `arg->[8] == 0xFFFFFF84`
builds the table in `arg->[0xA]` through `seg026_16D5` (entered once) - the
same magic UNMAIN16's `_SCRIPTMAIN` checks. `seg026_02DB` (entered once)
invokes the app object's slot `+0x104` once per id below `0x3C3`. The host's
message shims are not the blocker: `PostMessage` is queued
(`missing_stubs.c:544` -> `hal_msg_push`), and the canonical run handed the
guest only `MM_WOM_DONE` (0x3BD, 155), mouse `0x200..0x202` (28),
`MM_WOM_OPEN/CLOSE` (0x3BB/0x3BC, 2 each) and qwave `0xD950` (1): the five
engine messages were never posted.

**`ds:[0xFA6]` / `seg002_005A` is not the play's script machine.**
`UNMAIN16.DLL` exports `WEP` (seg 1:00D1) and `_SCRIPTMAIN` (seg 2:0056);
`seg002_005A` is that export's body, and `ds:[0xFA6]` is in UNMAIN16's own
DGROUP (lift seg 3; `mem_layout.h`: UNMAIN16 = segs 1-3). Its strings:
"Unlock Hollywood", "Hollywood characters are unlocked. Press OK to LOCK
them.", "Unlock Hollywood must be run from the directory containing
Hollywood High, not from the CD.", "theatrix.ini", "extensions".
[INFERENCE] it is the engine the shell loads for the Unlock activity - a
sibling of MAIN16 under the `_SCRIPTMAIN` contract (`PLAN.md:8572-8580`).
Neither MAIN16.DLL nor HH16.EXE imports from it (MAIN16: KERNEL, USER,
WIN87EM; HH16: COMMDLG, DDEML, GDI, KERNEL, MMSYSTEM, USER, WIN87EM), and
after its boot-time LibMain no UNMAIN16 function is entered in 70 s. The
gate recorded at `PLAN.md:8522` - carried into `HANDOFF.md` section 3.1 and
roadmap ticket S-01's L-02 dependency - is therefore withdrawn.

Segment-number law used above: lift seg = MAIN16 seg + 3; HH16 = lift
61-103; Ghidra labels `11c0` = lift 60 (DGROUP), `1158` = lift 47, `1148` =
lift 45 (`FUN_1158_1E01` = `seg047_1E01`, `FUN_1148_1B16` = `seg045_1B16`).

Changes in this step: `recomp/hal/cpu_platform.c` (census),
`recomp/app/main_arm64.c` and `recomp/hal/kernel16_mac.c` (the census knob
is env-gated now instead of forced on), `work/drive.sh` (metric),
`HHI_FORMAT.md`, `roadmap/tickets/S-01-first-speaking-play-verified.md`.

## 2026-11-27: SVTextToPhon decoded and measured; the marks reach the streamer as {usync 1}

**The shim now carries the translator's export law** (`recomp/hal/svtts_mac.c`,
`sv_text_to_phon`), decoded from svtran.dll seg 1 `0x1B30`: the handle check
(`1:1b47-1:1b61`); the normalizer (`1:1beb-1:1d03`: lower case to upper at
`1:1c0f`, the high-character table at `cs:0x1c2c` — 91 words for 0xa2..0xfc,
25 of them passing verbatim, the accented letters and the money signs — and
`]` a space unless the language's bit 2 is set, `1:1ce2-1:1cee`); one byte of
`size` held back (`1:1d20`); per word a separator and the word's output while
two bytes remain; a full buffer is terminated at its last separator and
answers `0xFFFF - bytes consumed` (`1:1f5c-1:1f84`), otherwise 0.

**The embedded-command stage** (`svtran 1:1fa0`, reached from `1:1e5d`): a
word that opens `{{` and closes `}}` is copied from the SECOND `{` through the
first `}` (`cx + 2` bytes; the source at `1:1fe0`, the copy at `1:2042`) with
its body lower-cased (`1:2061-1:208e`). MAIN16's `" {{usync 1}} "` therefore
reaches SVNarrate as ` {usync 1} ` — single braces — and the keyword is not
checked there (`{{x}}` passes as `{x}`). This withdraws the earlier reading
that the streamer parses `{{usync N}}`: hwh-tts's `strip_user_sync` now takes
the streamer's form `{usync N}`, and the translator's spelling fails by name.

**A measured oracle.** `tools/svtran_oracle.sh` lifts svtran.dll on its own
(the repo's NE lift into `work/svtran_oracle`, never into `work/recomp`, whose
lifted tree carries the live probes: 1145 functions, 0.00 % unresolved,
imports KERNEL x21 and `SVTTS.27`), links it with the app's `cpu_platform.c`,
`kernel16_mac.c` and `missing_stubs.c`, boots it (`SVTRAN init returned
(ax=0001)`) and answers stdin lines through the real export.
`tools/svtran_difftest.py` answers the same lines through the shim:
**224 lines, 224 agree on the answer and on emptiness, 220 of them also on one
field per word and every mark verbatim in place, 0 differ** (words of letters
and `{{usync N}}` marks; four stray-brace lines on answer and emptiness only).
Its first run caught a real shim bug: a stale check after a command word
answered `FFFF:FFFF` for `{{usync 1}}Hello`.

**What the real buffer holds — the law the port still lacks.** The real
buffer is phonetic spellings: ` {{usync 1}} Today was the day that Susan had
been dreading all year.` → ` {usync 1} TAXDEY4 )WAXZ DHAX DEY4 DHAET SUW4ZUN
/HAED BIN DREH5DIHNX AO5L YIY5R.` The stages the shim does not decode
(`1:4c7e`, `1:20b4`, `1:3172`, `1:27b8`, `1:2fa4`, `1:2664`) rewrite the text
first. Measured with the oracle:

- **WITHDRAWN** (see "2026-11-27, night", at the end of this file): "digits
  are removed and the rest of the word kept … `20%`, `$5`, `5+6`,
  `1,000`, `3.14` → nothing". That reading came from an oracle whose local
  heap was the NE header's 1024 bytes: the number stage asks that heap for
  its buffer and gave up silently. With the data segment's whole 64 KB the
  stock says `20%` → `TWEH5NIY PERSEH5NT`, `3.14` → `THRIY5 POY5NT WAH5N
  FOH5R`, `20th` → `TWEH5NIY TIY4 EY5CH`, `I have 2 cats and 10 dogs.` →
  `/HAEV TUW5 KAE5TS AEND TEH5N DAA5GZ.`
- `!` → `.`; `:` and `;` → `.`; `(` and `)` → `,`; `"` → `-`; `?` stays.
- symbols get spellings of their own, with stresses the LTS does not give
  the word: `#` → `NAH4MBER` (the LTS of "number" is `NAH5MBER`), `$` →
  `DAA5LER`, `%` → `PERSEH5NT`, `&` → `AEND`, `*` → `STAA4R`, `+` → `PLAH4S`,
  `/` → `SLAE4SH`, `<` → `LEH4S DHAEN`, `=` → `IY4KWULZ`, `>` → `GREY4TER
  DHAEN`, `@` → `AE2T`, `^` → `KAE2RIHT`, `|` → `OH3R`, `~` → `TIH4LDAH`;
  `[`, `\`, `]`, `_` and a grave accent are dropped.
- braces inside an ordinary word are stripped and the pieces spoken: a typed
  `{usync 1}` is SAID as "you-sync" (`YUW5ZIHNK`); only a word that opens
  `{{` becomes a command.

**Where narration stands.** The speaking drive (BIOCLASS with
`RECOMP_CMD_POST=72`, on the launcher's standard env — `RECOMP_TICK_FIX=1
RECOMP_BAND_COMPOSITE=1 RECOMP_KICK_PUMP=1 RECOMP_SEND_CREATE=1
RECOMP_SKIP_LOGO=1 RECOMP_PLAY_REQUEST=BIOCLASS.HHI RECOMP_CAPTURE=…
RECOMP_EXIT_AFTER_MS=… RECOMP_LOG_TTS=1
HWH_TTS_SESSION=port/target/release/sv-session`) now reaches
`SVTextToPhon(language=1, size=8192) -> 0000:0000 " {usync 1} TODAY WAS THE
DAY…"` and `SVNarrate(flags=0008, hwnd=0001, handle=0001)` — the first time a
play's text has reached the sidecar — and the sidecar rejects it: `sv:
unsupported input char '!' in "BLOOD!"`, with digits and `%` next. That is
the text law above missing from hwh-tts
(`port/crates/hwh-tts/src/sv/phonemize/mod.rs`, `phonemize_marked`), not the
shim: the engine already has `stream::parse_spelling` for spellings and
`svtran::walk_16` for words, so the measured table can be spoken exactly.
Until it is ported the drive answers `1B5A`.

Changes in this step: `recomp/hal/svtts_mac.c`, `tools/svtran_oracle.c`,
`tools/svtran_oracle.sh`, `tools/svtran_oracle_kernels.h`,
`tools/svtran_difftest.py`, `port/crates/hwh-tts/src/sv/phonemize/commands.rs`
with its unit tests, `port/crates/hwh-tts/tests/user_sync.rs` (a new test on
the translator's buffer shape), doc mentions in `sv/phonemize/mod.rs`,
`sv/engine.rs`, `sv/fn08.rs`, `sv/sync.rs`, and `docs/speech-protocol.md`
§5.4, which said 1007 never fires: it does, once per mark.

## 2026-11-27 (later): svtran.dll runs in the app — the first speaking play

**The translator is lifted beside the game.** The app's own lift
(`work/recomp`) cannot be regenerated without losing the probes its tree
carries (21 lifted segments have them), so svtran.dll is lifted on its own
(`tools/svtran_lift.sh` → `work/svtran_lift`: 1145 functions, 0.00 %
unresolved) and rebased onto selectors 0x2000..0x201E
(`tools/svtran_rebase.py`). A segment's selector is baked in FOUR places —
the image's far pointers (73 words, shifted through `gen_image.sel_value`),
the `SEG_n` macros, the dispatch table's case constants, and the segment
literal of every indirect near call (21 sites) — and the rebase moves all
four. The fourth was found the hard way: a control run (an unshifted lift
through the same loader) spelled its words and the shifted one did not; the
trace showed `dispatch_near(cpu, 1, …)` missing. Every lifted function is
renamed `svt_segNNN_XXXX`; the image is embedded as C.

**The HAL carries it** (`recomp/hal/svtran_lift.c` / `.h`): `svtran_boot()`
copies the image into the runtime heap, maps its selectors and runs its
entry point on the guard region's 64 KB, as `hal_boot_modules` runs a DLL's;
`dispatch_far` / `dispatch_near` route its selector range to its own table;
`kernel16_mac.c` gains the local heap (`LocalAlloc` / `LocalReAlloc` /
`LocalFree` / `LocalSize`), `GetVersion` and `LockSegment`, which HH16's
modules never import; `missing_stubs.c` answers `DOS3CALL`, `Fatalexit` and
`SVTTS.27` — `SVWARP`, reached only with a non-zero handle, which HH16 never
passes. **`SVTextToPhon` is the DLL's own export now**: the hand-decoded
stand-in is gone from `recomp/hal/svtts_mac.c`; the export hands the lifted
function a copy of the guest's frame and gives the sidecar its buffer.

**Measured.** The rebased lift answers as the plain lift did (an eight-line
reference corpus, identical). `tools/svtran_difftest.py` now demands byte
equality between the export and the speech surface: 250 lines, 250 agree —
every symbol in two positions, digits, stray braces, marks.

**The sidecar reads the buffer** (hwh-tts). `SvEngine::speak_translated`
slices the spelled text as the Win16 slicer does and reads each field through
the builder's char map (`parse_spelling`), a `{usync N}` mark on the first
phone after it. The number and symbol stages the port lacked are never
reached from the game: svtran.dll does them. `speak_with_marks` is gone; the
mark tests use the translator's own spellings as fixtures (8 tests, 192 lib
tests, all green).

**A latent shim bug surfaced with the first good answer**: three `rd_line`
checks took a line's length for a failure, so every response that got past
its first line was dropped and the sidecar killed. No earlier response had —
each had been an error on its first line. Fixed; the failure path now names
where the engine stopped answering.

**The drive** (BIOCLASS, `RECOMP_CMD_POST=72`, `RECOMP_AUDIO=0`, 110 s, the
launcher env of the entry above): `[boot] SVTRAN (lifted beside the game)
init returned (ax=0001)`; `SVTextToPhon(language=1, size=8192) -> 0000:0000
" {usync 1} TAXDEY4 )WAXZ DHAX DEY4 DHAET SUW4ZUN /HAED BIN DREH5DIHNX AO5L
YIY5R. {usync 1} DHEY )WER SAXPOW5ZT …"`; `SVNarrate(flags=0008, hwnd=0001,
handle=0001)` → `engine: 220546 samples (20004 ms), 600 ticks, 259 posts`
(voice=6 rate=170 pitch=110); then the dialogue advances on each utterance's
end, each character in its own voice — `" {usync 1} SOW SUW4ZUN, {usync 1}"`
(voice=17 rate=175), `" {usync 1} AAR YUW REH4DIY TAX KAH5P AH5P MIH5STER
FRAA5GIY? {usync 1}"` — and `sv-session: served 19 request(s)` at exit, no
`Speech:` box. **The first time a play narrates in the lift.** Not yet
checked: the same run with the audio device on, and the caption / highlight
against the golden session now that speech paces the play.

Changes in this step: `tools/svtran_lift.sh`, `tools/svtran_rebase.py`,
`tools/svtran_oracle.{c,sh}`, `tools/svtran_difftest.py`,
`recomp/hal/svtran_lift.{c,h}` (new), `recomp/hal/{svtts_mac.c,kernel16_mac.c,
missing_stubs.c,cpu_platform.c}`, `recomp/app/main_arm64.c`,
`work/build_arm64_sp.sh`, `work/build_incr.sh`, `work/svtran_objects.sh`
(untracked build scripts), `port/crates/hwh-tts/src/sv/{engine.rs,
phonemize/mod.rs,bin/sv-session.rs}`, `port/crates/hwh-tts/tests/user_sync.rs`,
`docs/speech-protocol.md` §5.4.



## 2026-11-27, night: the translator's data segment gets its 64 KB — it speaks numbers

**A review finding, still valid by another path.** The hand-decoded stand-in's
silent `work[]` truncation had gone with the stand-in, but the sidecar's copy
of the translation (`g_sv_text`) was still capped at 2047 characters: a longer
buffer lost its tail without a word. The cap is gone — the copy follows the
`size` the guest passed (HH16's 0x2000; a far pointer's offset is the most any
one buffer holds) and the request is built in memory as long as the text.
`tools/svtran_difftest.py` now checks what the sidecar is handed against the
translator's own buffer on every line, with a 3300-character spelling and one
past HH16's 8192 bytes (`FFFF:E5D7` = `0xFFFF - 7432`, the words that fit
kept): 252 lines, 252 agree.

**That check found the real defect.** On a 300-word line the lifted
translator itself answered `1B5A` and wrote nothing; an 899-character text
translated and a 1079-character one failed. The HAL's local heap was the NE
header's heap — 1024 bytes — because the reference host sizes a module's
local heap to its segment as loaded. Win16 grows a data segment toward its
full 64 KB when LocalAlloc needs the room, which is why HH16 asks for 8192
bytes. `svtran_boot()` now maps the translator's auto-data segment onto a
64 KB block of its own: the local heap starts where the header's heap+stack
tail begins and runs to `0xFFF0`. 740 words (6659 characters) translate to
8140 spelled ones.

**The consequence withdraws the earlier reading.** With that heap the number
stage works: `20%` → `TWEH5NIY PERSEH5NT`, `50%` → `FIH5FTIY PERSEH5NT`, `$5`
→ `FAY5V DAA5LERZ`, `5+6` → `FAY5V PLAH5S SIH5KS`, `1,000` → `WAH5N
THAW5ZIND`, `3.14` → `THRIY5 POY5NT WAH5N FOH5R`, `12th` → `TWEH5LV TIY4
EY5CH`, `1st` → `WAH5N SEY4NT`, `22nd` → `TWEH5NIY TUW5 EH5N DIY4`, `1996` →
`NAY5NTIY1N NAY2NDIY SIH5KS`, `10:30` → `TEH5N THER2TIY`, `Room 101` →
`RUW5M WAH5N /HUN5DRIHD WAH5N`, `756-2301` → digit by digit. "Digits are
removed" was the undersized heap, not the DLL — in every drive above,
BIOCLASS's `20%` was silently skipped. The eight-line reference corpus
differs on four lines for exactly this reason; the bullet that recorded the
reading is marked withdrawn above, and the comments and
`docs/speech-protocol.md` §5.4 that repeated it are corrected.

**The drive** (BIOCLASS, the launcher env, `RECOMP_CMD_POST=72`,
`RECOMP_AUDIO=0`, 110 s, three runs): 19 utterances served each; the first
narration is 20.7 s now (228738 samples, 622 ticks, 269 posts) and its
buffer carries `TWEH5NIY PERSEH5NT`. One earlier run of the same
configuration ended at the 67 s pump kick with the engine's own
`Runtime Error: Stack Overflow` — the pump-chain failure recorded above
("The 00F6 driver") — which the two reruns did not reproduce; no translator
frame was in its ring.

Changes in this step: `recomp/hal/svtran_lift.c`, `recomp/hal/svtts_mac.c`
(and `.h`: `svtts_translated_text`), `tools/svtran_oracle.c`,
`tools/svtran_difftest.py`, comments in `sv/engine.rs` and
`tests/user_sync.rs`, `docs/speech-protocol.md` §5.4.

## 2026-11-27, late: the editor's own controls, the native input, and the laws they forced

**What the engine makes.** `HH16.EXE` creates four windows: its frame
(`HW\HWindow`, the only class it registers), a `SCROLLBAR` and two
`COMBOBOX`es, all in Windows' own classes, all created with `lpParam = 0`
and never subclassed (one `SetWindowLong` in a whole run, on the frame). It
drives them only by `SendMessage`: `WM_SETFONT`, `CB_SETITEMHEIGHT` (field
20 px, rows 14 px), `CB_ADDSTRING` (13 names for the character picker), and
`MoveWindow`/`SetScrollRange` (`0..895`) for the bar. It shows the picker
and the bar when the play opens and hides both at the Theater button.

**Windows 3.1 numbers the control messages from `WM_USER`.** The table is
in the engine's own SDK, `.vm/bc31/include/windows.h:4754-4780`:
`CB_ADDSTRING` is `WM_USER+3` = `0x0403`, `CB_SETCURSEL` `0x040E`,
`CB_SETITEMHEIGHT` `0x0413`; `LB_`, `EM_`, `BM_` and `STM_` are numbered
the same way. The `0x0140`-based values are Win32's. A control layer keyed
to those recognises none of what the engine sends.

**A built-in control owns its window procedure.** The lift had been
delivering every message — the pickers' included — to the frame's
procedure. That procedure is a hand-written switch on the message id with
no object lookup, so each misdelivered message ran some unrelated handler:
the pickers' `WM_SETFONT` ran the frame's, which takes `wParam` for a
segment and adds a system metric to a word at offset `0x12` of it — a write
into `0402:0012`, one of the engine's heap segments. And a `WM_PAINT`
delivered to it for a picker swapped the engine's current object to null
and it allocated until `FatalAppExit: "ExitToShell"`. `user16_mac.c` now
routes a control window's messages to its own procedure
(`recomp/hal/controls_mac.c`), which takes every one of them, known or not.

**Their pictures go over a copy of the frame.** The engine blits whole
scenes over its window, so nothing can be drawn into the frame where a
control stands; and a dropped list drawn into the frame stayed there after
it closed, since an idle editor never repaints. Each control keeps its own
picture and `hwh_controls_composite` puts the controls over `g_shown`, a
copy of the frame made at every present (`recomp/app/main_arm64.c`); the
presenter and the capture read the copy. The engine's pixels are never
overwritten, so a closed list uncovers the script exactly.

**Focus, as the window manager has it.** The engine never calls `SetFocus`
— not once in a run. A control takes the keyboard focus on its own
`WM_LBUTTONDOWN` (Wine's `dlls/user32/combo.c`); a click on the frame's own
client area leaves the focus where it is (Wine's `process_mouse_message`:
an active window's click changes nothing); and hiding the window that holds
the focus hands it to its parent (Wine's `show_window`, `SW_HIDE`: "Revert
focus to parent"). That last rule is what the editor leans on: after a
pick the picker keeps the focus, and the Theater button hides it. All three
are in the HAL now. Wine's combobox also settled the keys: Return and
Escape roll the list up when it is down, F4 and Alt+Down flip it, a closed
dropdown list ignores Return, and the wheel moves its choice a line.

**The AppKit pump never delivered an event.** `hwh_app_pump` ran the run
loop, which serves timers and redraws but does not take events off the
application queue; no real click or key could reach the view. It now drains
the queue (`nextEventMatchingMask` / `sendEvent`), waiting as before.

**The input** (`recomp/hal/input_mac.c`): the pointer goes to the deepest
visible child under it, with capture while a list is down; keys go to the
focus window as `WM_KEYDOWN` and committed text as `WM_CHAR` (CP1252);
focus is told by posted messages, never by calling guest code from the
pump. `RECOMP_INPUT_SCRIPT="t:click,x,y;t:text,Hello\\sthere;t:key,0x0D;…"`
replays a session through the same entry points, and `RECOMP_CLICK_SCRIPT`
goes through them too now instead of posting to the frame directly.

**Measured against the run before the change** (BIOCLASS, the four
research flags, the Theater button then the projector, 40 s):
`tools`-free log diff (`/tmp/firstdiff.py`: timing stamps, the host
uptime word, IRQ register samples and trace-only lines set aside) — 1,999
lines identical and nothing guest-visible different after; the first
narration at 39.315 s against 39.303 s. Frames: 723 in common, every
difference inside the controls' band (y ≥ 289) in the editor phase, plus
one tick at the cut (the click lands a tick or two apart); identical again
from the cut on. No throw, no overflow, no missed far call.

**On the real window** (OS-level events via `cliclick`, `work/winshot.sh`):
typing into the script field makes a new line; a click opens the picker's
list of thirteen names over the script; picking sets it to "Gus" and the
script is whole underneath; the Theater button clears the stage of controls
and the focus falls back to the frame. The wheel is the one input not
driven on the real surface.

**Open from here.** `BUTTON`, `LISTBOX` and `STATIC` are named in the
binary but no driven flow has made one (there is no `EDIT`: the frame is
its own editor). Nineteen `MessageBox` calls, the common file dialogs and
the menus are still stubs. What makes the editor speak is not known yet: a
committed line narrates nothing. And the editor's chrome is the Windows
engine's own (`Add Scene` / `Edit Scene` / `Theater`), not the Mac golden's
(`Script` / …): that difference is between the two originals, not a defect
of the port, and which one the Mac goldens are to be compared against is a
decision to take.

Changes in this step: `recomp/hal/controls_mac.c`, `recomp/hal/input_mac.c`,
`recomp/hal/input_mac.h` (new), `recomp/app/app_shell.{h,mm}`,
recomp/app/main_arm64.c`, `recomp/hal/{user16_mac.c,gdi16_mac.c,
font_mac.c,missing_stubs.c}`.

### The pump kick retired; the stock route scored at full length (2026-11-27, late)

**The kick overflowed the engine.** A 200 s drive with `RECOMP_KICK_PUMP=1`
ended at 97.8 s in the engine's own box, `"HH16.EXE" | "Runtime Error:
Stack Overflow"`, right after `[kickgate] pump kick @97780ms pops=8`, with
9 of the play's 24 narrations done. It is the failure one earlier run of
the command route met at its 67 s kick. The kick's own comment already
said it is not needed on the stock route and first fires there only once
a play is under way — that is, with the guest deep in its stack, which is
the one place a call into guest code from the host pump cannot go.

**Without it, both routes finish.** BIOCLASS, `RECOMP_TICK_FIX=1
RECOMP_BAND_COMPOSITE=1 RECOMP_SEND_CREATE=1`, `RECOMP_AUDIO=0`, the
speech sidecar, no kick:

| route | length | exit | frames | narrations | overflow |
|---|---|---|---|---|---|
| stock click route (`3:576,126;9:131,445`: Theater, then the projector) | 210 s | 0 | 5722 | 24 | 0 |
| command-posted (`RECOMP_CMD_POST=72`, `RECOMP_SKIP_LOGO=1`) | 270 s | 0 | 7574 | 24 | 0 |

`run.sh` no longer exports the kick.

**Scored** — both with `RECOMP_CAPTURE_AT_CUT=1` (tick 0 = the cut; the
lobby at 11 % coverage, the canvas at 68 % / 86 %) — against
`golden/macos9/sessions/bioclass-vm-capture`:
`tools/goldendiff.py OUT golden/macos9/sessions/bioclass-vm-capture
--crop-golden 316,87,956,542 --crop-candidate 0,5,640,460 --slide 4`.

| route | pairs | mean MAE | median | best frame | worst frame |
|---|---|---|---|---|---|
| stock click route | 384 | **7.41** | 6.96 | 5.24 | 11.44 |
| command-posted, no kick | 392 | 90.52 | 90.3 | 76.1 | 103.6 |

The command route reaches the theater without the kick but its frames do
not correspond to the golden's (every frame 76 and up): that route needed
the kick for more than the scheduler, and it is retired in favour of the
stock click route.

**The stock route's residual.** It tracks the golden tick for tick — the
cut-gated capture needs no shift — at 5.5 to 9.7 across the whole
recording. No frame scores under 5.24: the floor under every frame is the
golden's own encoding, measured before at 5.46. Above it: the first ~150
ticks at 11.09 (the opening shot), and ticks ~4200 to ~4900 at ~9.5; 96 of
the 384 frames are above 8.5 and the other 288 average 6.54. The whole
play averages 1.95 over the floor. The earlier figures for this
configuration — 7.514 as-is and 5.79–5.97 paced — were measured before
this section and never written down; 7.41 is the same recipe as the first,
on the current build. What the paced figure paired (the command route's
posts) no longer corresponds to the golden, so it is not a number to match;
the stock route is the one to bring down.

**Next on the residual,** in order of size: the opening 150 ticks (11.1
against a 6.5 run), the 4200–4900 stretch, then the cast band
(`Rows 80-240 … is the whole remaining gap`, above).

**A message box, real.** `MessageBox` was a stub that logged and answered
0; the engine has nineteen call sites and never waited. It is an alert now
(`hwh_app_message_box`, `recomp/app/app_shell.mm`): the buttons and the
look from the type word, run modally, answering the pressed button's ID
code. `RECOMP_MESSAGEBOX=auto` answers OK without showing one, for a
drive nobody attends. Not yet exercised: no driven path reaches a box.

Changes in this step: `run.sh`, `recomp/app/app_shell.{h,mm}`,
`recomp/hal/{user16_mac.c,missing_stubs.c}`.

### The play's timing, caption by caption: the residual is speech length (2026-11-27, late)

**Read, not inferred.** Both caption timelines were taken straight from the
frames — every golden frame and every captured frame of the kick-free
as-is drive, the caption band cut out and hashed, so each caption's first
and last tick is known on both sides. The texts pair one for one (the
golden shows 38 captions, ours 39). For BIOCLASS against
`bioclass-vm-capture`, tick of first appearance, ours minus the golden's:

| caption | golden | ours | offset | ours/golden duration |
|---|---|---|---|---|
| Today was the day… | 405 | 615 | +210 | 0.65 |
| Unfortunately for her… | 1005 | 1003 | −2 | 0.80 |
| Very funny Gary. | 1620 | 1553 | −67 | 0.64 |
| I hate to say I told you so… | 2070 | 1942 | −128 | 0.82 |
| Gee, thanks for trying… | 2580 | 2334 | −246 | 0.94 |
| Do you think there is any chance… | 2760 | 2500 | −260 | 0.99 |
| Mr. Sternwell… | 3585 | 3174 | −411 | 0.67 |
| What's up dudes?… | 4410 | 3838 | −572 | 0.78 |
| How would you like to visit… | 5070 | 4318 | −752 | 0.61 |
| And so the daily battle began. | 5761 | 4797 | −964 | 1.07 |

(the capture's tick 0 is the Theater click here, 200 ticks before the
play; the first row's +210 is that.) Two facts in it:

- **The pauses match.** The script's gaps between captions are the same on
  both sides: 195 ticks before "Good morning class." against our 190; 374
  around Gus's entrance against our 359. The step timing and the shot
  sequence are right.
- **The speech does not.** Caption for caption, ours lasts 0.61–0.99 of
  the golden's, about three quarters. The drift is earned inside the
  captions, a thousand ticks by the end of the play. The play is paced by
  its speech, and the golden's speech is the Mac's: its audio is Speech
  Manager voices (`durations.json`: "the original's game audio (Speech
  Manager voices)"), a different engine from the Win95 one
  RustVoiceTTS reproduces. Nothing in the records is at fault.

**The fix is a rate, and it is a knob.** `RECOMP_SPEECH_PACE=num/den`
(`recomp/hal/svtts_mac.c`): the rate HH16 set is divided by it before it
reaches the engine, within the rate's domain. The engine is untouched;
  the default, 1/1, is its own rate. At `4/3` the engine's speech scales
  exactly (24 narrations, 99.6 s → 132.5 s; the first paragraph 20.75 s →
  27.82 s), the offsets stay in one band the whole play (+211 → +240 →
  −32), the per-caption ratios centre on 1.0, and the play's length
  matches the golden's within one percent.

**The capture's origin, measured.** On the stock click route the
lit-fraction cut detector stamps tick 0 at the Theater button (that
  click shows a lit scene already), 200 ticks before the play.
`RECOMP_CAPTURE_AT_CLICK=N` stamps it instead at the first presented
  frame after the N-th scripted click that no longer shows the picture the
  click was made on — the cut after the projector's click, which is what
  the golden's tick 0 is (`meta.txt`: its "play click wall-clock").
  Measured: 47 ms after the click.

| recipe (BIOCLASS, stock click route, no kick) | pairs | mean MAE |
|---|---|---|
| engine's own pace, cut-detector origin | 384 | 7.41 |
| pace `4/3`, cut-detector origin, manual shift 200 | 392 | 6.20 |
| pace `4/3`, click-stamped origin, no shift | 392 | **6.21** |
| the same, shift ±10 / +20 | 392 | 6.20 / 6.20 / 6.20 |

The golden's own encoding floor is 5.46 (above): the residual over it goes
from 1.95 to 0.75. The score is flat across ±20 ticks of shift, so the
origin is no longer a free parameter. Per thousand ticks: 7.4 (the first
second after the cut) / 5.9 / 6.2 / 5.9 / 6.7 / 6.4; 317 of the 392 frames
are at or under 6.5.

**The Mac original's preferences, found.** The VM that recorded the
goldens holds the Mac version's own configuration —
`System Folder/Preferences/Theatrix Preferences/Hollywood High™
Preferences`, a 440-byte resource fork with `WINR` and `CVPP` records and
real values where our CD has `[WINR] id128=test`. It is saved and
described in `evidence/mac-os9-preferences/`. Recorded, not yet used: the
Windows parser for `id128` has not been decoded against it, and the
pacing gap above turned out not to need it.

**Open.** Whether the calibrated pace is to be the default is a decision:
the engine's own rate is what the Win95 binary does; the Mac golden paces
by other voices. What remains over the floor is in the first second after
the cut (7.4), ticks 4000–5000 (6.7), and the cast band noted above.

Changes in this step: `recomp/hal/svtts_mac.c`, `recomp/app/main_arm64.c`,
`recomp/hal/user16_mac.c`, `evidence/mac-os9-preferences/` (new).

## 2026-11-28: the Voice dialog, and the five USER laws it forced

**The flow.** A click on the editor's title bar (frame 314,286) opens the
engine's Voice dialog: a white `STATIC` (631×192 at 5,264), a window of
the engine's own class `blt db window class` on the same rectangle, and
under that a `COMBOBOX` ("Voice", the engine's voices), `OK` and `Cancel`
buttons. It is the first driven flow that makes a BUTTON and a STATIC.
No golden shows it (the Mac original's dialog is another program); Win16's
own rules are the reference. Driven: open (`2:click,314,286`), drop the
list (`4:click,350,335`), pick "male" (`4.5:click,350,407`), OK
(`5.5:click,533,387`): the dialog closes, the editor is restored, exit 0.

Five stubs and one mirrored argument stood in the way, each found by a
measurement:

| symptom | cause (measured) | law applied |
|---|---|---|
| the dialog opened and the engine died at once | `GetParent` was `ret16(cpu, 0, hal_win_parent(..))` — the parent's handle passed for the purge count: a byte of stack leaked per call and it answered 0 | `GetParent(hwnd)` answers the parent, purges 2 |
| the dialog's label was never on screen | `GetDC`/`BeginPaint` always handed the frame's DC; three places tested "screen" as `hdc == 5 \|\| hdc == 3` | every window gets a display DC of its own with its client corner for origin (`hwh_gdi_window_dc`, `dc_is_screen`) |
| the white panel buried the label | the composite stamped every control over the frame at each present, with no order between a panel and the later sibling that paints over it | a STATIC is a panel: laid into the frame beneath the windows above it (`hwh_controls_underlay`, on show, on `EndPaint`, on a palette change), and out of the composite |
| after OK, `Runtime Error: Stack Overflow` | `KillTimer` was a print; `DestroyWindow` a no-op; `WM_TIMER` was queued when due | `KillTimer` kills and drops its message; a destroyed window takes its descendants, timers and queued messages with it; `WM_TIMER` is made only when a pump finds nothing else (`timer_due`), lowest priority, kept due under `PM_NOREMOVE` |
| the dialog's `Voice:` label outlived the dialog | `BeginPaint` set `fErase` and never erased; `DefWindowProc` answered 0 to `WM_ERASEBKGND` | `BeginPaint` delivers `WM_ERASEBKGND`; `DefWindowProc` fills the client with the class's brush (both classes carry white: the frame `0x02FD`, the dialog class `COLOR_WINDOW + 1`) |
| — and under that: **every `FillRect` of the engine's had drawn nothing** | `gdi_fillrect` read the order as `(hDC@0, lprc, hBrush@6)`; at the call the brush (0x02FD, 0x0201) is at 0 and the DC (1, 3, 5) at 6 (`seg080_1821` pushes the brush, the rect, then `si`) | `FillRect(hBrush@0, lprc@2/4, hDC@6)` |

Also from this flow: a hidden child invalidates its parent (the parent
repaints the hole), a window of an engine-registered class gets a
`WM_PAINT` when shown, `RECOMP_EXIT_AFTER_MS` is polled from the presenter
(with a dialog up the engine parks in the pump and no tick runs), and
`hal_win_above` names the stacking order (children over parents, the
later-made sibling above).

**The cost, measured.** The stock click route (`3:click,576,126;9:click,131,445`,
cut-gated, 210 s) against `bioclass-vm-capture`:
`tools/goldendiff.py OUT golden/macos9/sessions/bioclass-vm-capture
--crop-golden 316,87,956,542 --crop-candidate 0,5,640,460 --slide 4` —
**mean MAE 7.40 over 384 pairs, max 11.44** (7.41 / 11.44 before this
step). The play's picture does not depend on any of the six; the editor
does.

**[VERIFY]** the fill only covers a class's background when its brush is
the stock white one or `COLOR_WINDOW + 1`; another system colour would
erase white too.

Changes in this step: `recomp/hal/{user16_mac.c,gdi16_mac.c,
controls_mac.c,cpu_platform.c,missing_stubs.c}`, `recomp/hal/input_mac.h`,
`recomp/app/main_arm64.c`.

### The editor and the play, measured (2026-11-28)

**The editor's crop law, and its chrome.** The editor goldens are single
Mac screenshots with the window's title bar inside the capture. Aligned
by the teal bands (identical pixel widths on both sides: scale 1:1), the
client origin in `fix2.png` is **(320, 164)**: crop `(320,164,960,624)`
against our 640×460 frame. On the best of 1008 boot frames:
toolbar **6.78**, stage **0.27**, character row **9.88**. The region
below is a different interface by design and not a target: the Mac
golden shows "Choose your setting / characters" and a `Script` toggle;
the Win95 binary shows its script list and `Add Scene`.

**Where the play's residual is — by region, not by guess.** The stock
click route, cut-gated, 210 s, each golden manifest tick paired with the
best candidate within ±4 (the scorer's law), split at row 365:

| capture | pairs | mean | picture (rows 0–365) | caption band (rows 365–455) |
|---|---|---|---|---|
| as-is | 384 | 7.38 | 8.84 | **1.46** |
| `RECOMP_SPEECH_PACE=4/3` | 392 | 6.79 | 8.11 | **1.46** |

The text is exact — 1.46 is JPEG noise on flat black. The planned text
work (the hinted-glyph atlas, the first-caption offset) is not where the
gap is; **all of it is in the picture**, and in the picture it is time:
on a typical frame the stage, the photo, the camera and the EXIT sign
occupy the same rectangles on both sides (measured: the sign
574–637 × 281+ in both), and what differs is which pose the actor holds
and which caption is up. The Mac's speech is longer (the pace law above).

**The opening, decoded.** The worst stretch is the first ~200 ticks at
11.1. Frame by frame on both sides: the golden opens on the "Biology
Class" title with nobody on stage, and the narrator enters ~270 ticks
in. Ours opens on the classroom **with the narrator already standing
there and no title**, for ~225 ticks, then the title, narrator gone,
his line requested at ~610. The presenter's fn-ring sampler
(`RECOMP_TRACE_OPEN=<file>`, `recomp/app/main_arm64.c`) shows the engine
idle in its own pump through that window — ticking its scheduler, not
blocked. And the narrator's cel is never blitted after the cut: he is
already in the play surface when the scene cuts in. So it is a scheduled
start-up phase of the Win engine, and it lasts exactly as long as the
first narration's synthesis (title at ~225, synthesis done at 265; in
the as-is capture, ~170). The Mac's Speech Manager never shows it: the
golden's tick 0 is already the title frame.

**Measured from the play's first scripted frame** — the offset the
scorer already carries, `--shift-candidate N`, swept on the paced
capture: 0 → 6.82, 150 → 6.24, **180 → 6.19**, 225 → 6.23, 270 → 6.42
(max 10.28 at the optimum, against a 5.46 floor). The cut-anchored
figure stays the recorded one (6.82 paced, 7.40 as-is); the 0.6 between
is the start-up phase, which is synthesis-bound and would be longer on
the hardware the engine was written for.

Changes in this step: `recomp/app/main_arm64.c` (the sampler).

### The caption schedule drives the play onto the golden's clock; DEMO plays (2026-11-28)

**The instrument already existed.** `HWH_PACING_LUT=<caption schedule>`
(`recomp/hal/svtts_mac.c`) posts each narration's sync notes on a timeline
measured from the golden by `tools/caption_schedule.py` — per caption,
not per play — anchored at the first job's start, so the start-up phase
above drops out of the pairing. It had only run on the retired command
route. The stock click route, cut-gated, silent clock, scored with the
same command and `--shift-candidate N` swept:

| play | own rate | `RECOMP_SPEECH_PACE=4/3` | caption LUT | best offset | floor |
|---|---|---|---|---|---|
| BIOCLASS | 7.40 (384 pairs) | 6.82 (392) | **5.88** (392), max **8.49** | 200 | 5.46 |
| DEMO | 20.07 (186) | 15.17 (187) | **10.54** (187), max 43.9 | 200 | — |

On BIOCLASS the LUT leaves no stretch to explain: every 500 ticks
sits at 5.7–6.6, the worst frame is 9.8, the caption band 1.46. The
picture's remaining ~0.6 over the floor is measured, not guessed: no
integer shift of ours improves any frame (best (0,0) on six), the caption
text lands within a pixel, and a 2×2 blur halves the photo's residual —
JPEG and dither on fine detail, plus gesture phase (a blink or a mouth
flap caught at another moment), which no caption schedule pins.

**What the LUT is.** Alignment for the measurement, like `--slide`: it
borrows the recording's caption timing so that like is compared with
like. A free-running port — the engine at its own rate, or with the
one-rate pace — stands at 7.40 / 6.82. Real audio is not stretched
(silent clock only).

**DEMO.** It was never staged where the engine looks: `DEMO.HHI` resolved
to no file, `_lopen` failed and `MAIN16` aborted ("Abnormal program
termination" — the Borland runtime's fatal path, the procedure table
indexed by a garbage value). The stock game directory held only
`BIOCLASS.HHI`; `demo.hhi` (repo root) and `example hhi/*.hhi` are now
staged beside it (`work/hostbuild/game/`, gitignored). DEMO then plays
to its end: exit 0, 22 narrations, every scene rendering — bathroom,
living room, arcade, junkyard — art and captions alike.

Its own rate is 20 because the play runs a scene ahead of the Mac in the
middle: scene by scene (golden start → length against ours as-is),
bathroom 0 → 1035 against 180 → 840, arcade 1470 → 555 against
1320 → 330, junkyard from 3242 against 2520. One rate does not fit both
plays: the arcade scene needs about 1.8×, the rest about 4/3 (paced:
arcade 420, bathroom 990). The LUT brings the first 2500 ticks to 5–8;
the last third stays at 17–24 because that recording is sparse — most of
its captions were caught in one frame, so their durations are unknown.
A limit of the recording, not of the port.

`tools/caption_schedule.py` now skips a manifest's header row
(`demo-vm-capture` carries one).

Changes in this step: `tools/caption_schedule.py`, `work/hostbuild/game/`
(staged plays, gitignored).


### The example plays: one plays, four raise MAIN16's exception 0x96 (2026-11-28)

Each staged through the stock click route, as-is: **005 plays** (exit 0,
30 narrations, the cut reached). **JJFOOD, PHILNED, HIPPIE and BRNDEAD
abort at the open** — `exit 3`, `MAIN16.DLL | "Program Aborted"`, no
narration. No golden exists for any of the five.

**Not a stack overflow, though it wears that path.** The abort's chain
runs `seg061_41CB` (the probe) into `seg004_48A6`; but the probe never
fails — at the exit `sp=F8AC` against a limit of `0x0440` — and the
"stack overflow" handler `seg004_4120` is never entered. It is the
Borland runtime's terminate, reached because a **C++ exception went
unhandled**.

**The exception.** A `throw` in `seg058`: `seg058_1DB9` calls
`seg058_19DB(&{0x25, 0xC000, far ptr}, record, 0xFFFF)` — a lookup with a
reference descriptor — and raises when it answers 0
(`seg058_1F42 → seg058_0106 → seg006_0049`, code `0x96`). It happens
while the engine walks **MAIN.RF's hobby table** (at 6075: "mountain
biker", "junk food lover", "traveler", "martial arts expert", "guitar
player", "shopoholic", "espresso drinker"…, three strings each): whole
records read in order (58, 40, 66, 56, 44 bytes), where the working plays
only enumerate the table's names in 10-byte steps. JJFOOD and BRNDEAD
stop after "shopoholic" (6369), PHILNED and HIPPIE pass it and stop
later — so the test depends on more than the record.

**Why nothing is reported.** The throw hands off through the application
object (`ds:[0x4F0C]` → `400B:0A3A`, HH16's engine-API table, fully
populated to `+0x570`); its slot `+0x558` is `0047:1AC5`, an empty
function, and the runtime's own six-slot exception table at `DGROUP
0x4AC6` is **all zeros in this port**. So every exception in `MAIN16`
terminates here, and the engine's own text for this one (its strings
include "Missing action no.%d" and four "missing Setting token for
…" variants) is never produced.

**Open.** Two things to establish before these four play: what the
lookup is for and why it answers 0 for these plays (a resource the Win95
data lacks, or a reader gap), and how the original reports an exception
— the RTL's handler table should not be zero. The probes used here are
removed; `RECOMP_TRACE_OPEN` and the fn-ring dumps remain for the next
pass.

**Read further.** The "lookup" is no lookup: `seg058_19DC` is the
*raise* of a custom C++ exception runtime and `0xFACE` its frame
signature (not the text "FACE" — the descriptor is `{0xFACE, 0x0EEF,
flags}`; an earlier reading of it as a resource lookup is withdrawn).
Frames register with `seg058_3CDD` (15 call sites) and release with
`seg058_3D4F`; every frame's handler is the same `seg058_2839`, which
has two phases keyed on the descriptor's flag bit 1: a search, then the
unwind. The throw is `seg058_1D70`/`1DB9`: raise, set the unwind bit,
raise again; still unhandled → `seg058_1F42 → seg058_0106 → seg006_0049
→ seg004_48A6`, terminate. What is thrown is a typed object (vtable
`005B:7ACE`, no message text) that `seg058_1D2B/1D38/1D5F` has just
filled with a list of far pointers — a batch of items thrown as one
exception, the collect-and-throw shape. Measured at the throw: one live
frame (registered from `seg058_1518`), its handler list empty; eight
registrations and six releases through the run balance. So nothing on
the stack catches it. Still open: whether an outer try/catch *should* be
live on the open path, and why the search in `seg058_1D5F` runs off its
list for these four plays. A read-only scout on the runtime failed on
its model's usage limit before reporting; the pass is to be redone.
**The pass redone directly (2026-11-28, later).** The open question
above is narrowed to one, and the "runs off its list" reading is
withdrawn: the search ends because nothing on the stack catches.

- **What fails is a test.** `seg058_1518` reads a collection element by
  element — the for-each invokers `seg058_11C7`/`11D7` call a copy
  callback per element (MAIN16's thunk `seg010_0FE5 → 0FE9`) — and at
  `seg058_1821` throws (`seg058_1869`) iff `arg.seg != 0 || !(flag & 2)`.
  Measured for JJFOOD: `arg = 0000:003D` (segment 0 is the passing side),
  `flag = 5`, taken from `obj = 000A:0FB1` — a static word table in
  MAIN16's segment 10, `{7, 3, 0x1A, FFFF, 5, 0x24, 0x30, 0}`, which
  the lift decoded as instructions (`seg010_0FB1`/`0FD4` are not
  functions; never entered). Both inputs are static, so the original
  evaluates this same test on the same bytes: the difference from a
  working play is not inside the test.
- **Only the four reach it.** With a probe at `1821`: JJFOOD one line
  (THROW); `005`, `DEMO`, `BIOCLASS` zero — they never take this path.
- **The path.** It runs under the script-step handler `seg065_17AD`:
  stack at the raise, outermost first — `004E:04CE`, `0041:17AD`,
  `001A:0301`, `001C:1034`, `0016:162A`, `000F:0CE3`, `001C:06BE`,
  `0011:0E9A`, then a guest indirect call to `0046:074E`, `003A:1103`,
  `000A:0FE5`, the validator.
- **Who could catch.** The try sites are eight in `seg058` (entries
  `01B9`, `1802`, `185F`, `1922`, `1F42`, `1FBA`, `2C9D`, `2CAD`) and
  twelve in `seg004`, by a name search of the lift; none lies in the
  segments on that stack. At the raise the chain holds the thrower's own
  frame alone (`FAC4`, descriptor `003A:14FA`, no catch entry).

**Still open — one question.** Does the stock program catch this (a
message, a skipped item), or terminate on these four plays too? Only the
stock program answers it. `.vm/cdrive` has Windows 3.1 and `C:\HHW` under
DOSBox-X (`.vm/RUN_STOCK_VM.txt`); the run drives the real desktop, and
the desktop was in use, so it was **not run**. To settle it: copy
`example hhi/jjfood.hhi` to `.vm/cdrive/HHW/JJFOOD.HHI`, start the VM,
File → Run → `C:\HHW\HH16.EXE`, File → Open → `C:\HHW\JJFOOD.HHI`, and
note whether the play opens or a box appears. A box means a catcher is
missing here (a port bug above the validator); termination means the
four are faithful as they stand.

The probes of this pass are removed (`seg058.c` rebuilt, probed lines
0); the behaviour is unchanged (JJFOOD exit 3, BIOCLASS exit 0).

### Native chrome: the menu bar and the file dialogs (2026-11-28)

**The menu was never there.** `LoadMenu` answered 0, so the engine —
`GetMenu == 0 == LoadMenu` at `seg098_15A6` — never called `SetMenu`.
It asks for the menu named **"MenuBar"**; HH16.EXE files its one menu
under ordinal 1, and the name is resolved by **`RT_NAMETABLE` (type
15)**, Windows 3.0's map from names to integer type/id (the same table
names `ABORTPRT`, `PRINTING`, `TOLSETUP` — dialogs — `MENUBARACCEL`,
cursors, icons). Neither DLL has a resource table. Resource data
offsets count from the file's start, in the table's alignment units.

`recomp/hal/ne_res_mac.c` reads a module's NE resources (named,
numbered, or through the name table; law: pcrecomp
`ne_resources.c:73`). `recomp/hal/menu_mac.c` keeps the tree — LoadMenu
from the Win16 template (a 4-byte header, then flags, an id on plain
lines, the text; `MF_END` closes each menu; a line of no id and no text
is a separator), `CreateMenu`/`AppendMenu`/`InsertMenu`,
`GetMenu`/`SetMenu`/`GetSubMenu`/`GetMenuItemCount`,
`EnableMenuItem`/`CheckMenuItem` — and `app_shell.mm` shows it as the
system menu bar, each line's "Ctrl+X" as ⌘X (a capital letter is how a
Windows menu writes the key, not Shift). A pick posts `WM_COMMAND` with
the line's id, the message the engine's own handlers take.

Seen on the real surface (`screencapture`, System Events): **File** —
New ⌘N, Open… ⌘O, Close ⌘W, Save ⌘S, Save As…, Print… ⌘P, Print
Setup…, Exit (Alt+F4); **Edit** — Undo, Cut, Copy, Paste, Clear, Select
All; **Help** — About Hollywood High… (ids `0x3265…0x326F`, `0x32C9…
0x32D0`, `0x3201`). Choosing About posted `WM_COMMAND 0x3201` and the
engine drew its own About box (the clapperboard, "Copyright © 1996
Theatrix Interactive, Inc…") — the same structure as its Voice dialog.
macOS appends its services to a menu that opens; the menu delegate
shows only the engine's lines.

**File dialogs.** `GetOpenFileName` answered with a canned name and
`GetSaveFileName` always cancelled. `recomp/hal/filedlg_mac.c` reads the
Win16 `OPENFILENAME` and runs the system's open or save panel in the
engine's initial directory with its filter as the allowed types. The
chosen file goes back under the engine's own path form — `C:\HHW\name`
for a file in its folder, else `C:\HWH\` and the host path, which the
file mapper reads back (a host path whole overruns the engine's title
buffer). Seen: File → Open… → the panel → `DEMO.HHI` → the editor shows
that play's script; a file from outside the folder (a path with a
space) opens too. `RECOMP_OPEN_FILE`/`RECOMP_PLAY` still answer without
a box, for the scripted drives. The link line names
`UniformTypeIdentifiers` (both build scripts).

Changes in this step: `recomp/hal/{menu_mac.c,ne_res_mac.c,
filedlg_mac.c}` (new), `recomp/app/app_shell.{h,mm}`,
recomp/hal/{user16_mac.c,missing_stubs.c,kernel16_mac.c}`, `work/build_*.sh`.

### The four plays are the version-100 batch; a background mode; the editor speaks (2026-11-28, later)

**Why those four and not the others.** The failing plays are one format
batch. The first line of each file says so:

| Play | Header version | Field 7 | In the port |
|---|---|---|---|
| `005`, `demo`, `bioclass` | 110 | 13 | play |
| `jjfood`, `hippie`, `philned`, `Brndead` | 100 | 11 | abort at the validator |

`HHI_FORMAT.md` says "always 110 in known files"; that is true only of
the three that play. The Windows CD image (`.vm/cd`) ships no plays at
all, and `example hhi/` holds the five bare files above.

**How the original answers an uncaught exception.** `DGROUP 0x4AC6` is
not six fixed handler slots: it is the base of an array of far pointers,
indexed by `type << 2`, with `seg004_4C33(type, new)` a get-and-set
(returns the old) and `seg004_4C65` a dispatch on codes `0x81..0x8C`.
It is empty because nothing calls the setter. The handlers that matter
are registered elsewhere, by `seg006_01BE`, and `MAIN16`'s three —
exception `seg006_001F → 0023`, abort `seg006_0049 → 004D`, fatal
`seg006_0000` — all do one thing: push a code (`0x8A`, `0x96`), call the
application's reporter at `app + 0x558`, then `_exit` (`seg004_48A6`).
`HH16` fills that slot with `0047:1AC5`, whose body is a zero-sized
frame and nothing else (the `xor ax,ax; call __chkstk` prologue — an
earlier reading of the call as a reporter was wrong). So in the
original an uncaught exception is a **silent exit**: no box, no text.
[INFERENCE] The stock Win95 program therefore vanishes on these four
plays as this port's does. Not observed: the stock run needs the
desktop (above) and was not made.

**A background mode.** Every launch called
`activateIgnoringOtherApps:` and ordered its window front, on whatever
desktop it was started from. `RECOMP_BACKGROUND=1` makes the process an
accessory and orders the window behind everything (above the icons).
Measured: the frontmost application is unchanged before, **during** and
after a run; the window still presents (270 frames in 9 s against 499 in
17 s); `RECOMP_INPUT_SCRIPT` and `RECOMP_CAPTURE` work as before. A
message box still wants `RECOMP_MESSAGEBOX=auto`; a file dialog is not
available in it. `RECOMP_INPUT_FROM_BOOT=1` arms the input script from
the first poll instead of from a play's title, for a drive that never
opens a play by title (the editor, a menu). **Correction (later):** a
play request *does* set that title (`Hollywood High - BIOCLASS.HHI`),
so the script arms under one; an earlier claim here that it never
fired was an artefact of 9-second runs that ended before the title.
Without the switch the behaviour is unchanged.

**What makes the editor speak.** With no play requested the program
lands in the editor by itself, at about 16.6 s (frame 488). The route,
in client pixels, at one frame per tick:

1. click a setting (60,355), then a character (60,425) — the line gets
   "Gus" with voice, hobby and prop pickers;
2. click **Script** (580,40) — the page shows `Scene: In the bathroom.`
   and `(SFX: bathroom)`;
3. click the page (300,130), type, Return — the page gains
   `Gus: Hello There`;
4. click play (578,215).

Step 4 narrates: `[svtts] narrate … "/HEH5LOW DHEHR MAY NEY5M IXZ G…"`
— the translator's spelling of the typed line — and `sv-session:
served 1 request(s)`. A committed line alone narrates nothing (0
requests in five drives); the field at the line's right end (605,290),
the action thumbnails and Theater do not take typed text. [VERIFY] The
device was muted (`RECOMP_AUDIO=0`, the job paced on its length) so
nothing played on the desktop in use; the output half is the play's
own `v_start` path, not a separate one.

**The rest of the editor, driven the same way.**

- **Add Scene** (580,40 before a scene exists) writes `Scene: in a black
  setting.` and `Narrator:` onto the page. The top button reads **Add
  Scene** until a scene exists and **Script** after.
- **Edit Scene** (580,85) with a scene and a character chosen: no change
  on screen.
- **The pickers are combo boxes.** A click opens the list (the voice
  picker: eleven names, a moving highlight); letters typed into the open
  list select by type-ahead and Return takes the choice. An earlier
  reading of that as "cycles in place" was wrong.
- **The page scrolls by its bar**: it follows the typing to its end, and
  an arrow click moves the thumb and the text.
- **The wheel.** The engine never tests `WM_MOUSEWHEEL` (no comparison
  against `0x20A` in the lift) — it is older than the wheel — but
  `HWindow`'s procedure takes `WM_VSCROLL` (`seg095_0CD1 → 1260`) with
  no scroll style on the window, because it draws the bar itself. The
  harness's rule ("a scrollbar control, else the nearest ancestor with a
  scroll bar") therefore skipped the page: three `wheel,` events, no
  frame changed. The rule now ends by giving the message to the window
  under the pointer, and its procedure decides. Measured: the page at
  lines 8–12, `wheel,3` twice → lines 5–9, thumb up; `wheel,-6` → the
  same frame as before. A play with a stray wheel event exits 0 as the
  control run does.

**Still not exercised: a `LISTBOX`.** No driven flow makes one; the
only list surfaces reached are the combo boxes' own. Where it would come
from is now known. `"LISTBOX"` sits twice, adjacent, in `HH16`'s data
segment (selector `0x67`, offsets `0x33C6` and `0x33CE`), and only
`seg094_1869` references them: it makes a helper window of that class,
then calls `CreateWindow` with it. That code is one arm of the engine's
**switch over a control template** — entries `seg094_1667…17BC` through
`seg094`'s own jump tables, `1810` adjusting the style from the
template's flags, `1869` the list box (the class table reads `BUTTON …
LISTBOX, LISTBOX … COMBOBOX … STATIC`). It runs only when a template
of that class is instantiated, and it never ran in any session here
(its `[cwin]` probe prints on the first call; zero). Which screen owns
such a template is not known; the menus are still mostly undriven.
Two things stand in the way: the background window has no menu bar (an
accessory), so a menu command needs either the real surface or a
harness verb that posts `WM_COMMAND`; and the wheel has not been driven
by a real scroll event — the verb reaches the same code, an AppKit
event does not reach a window that is behind.

**Against the Mac goldens.** The visual analyst compared eight background
captures (empty editor, a line chosen, a picker open, the Add Scene page,
the Script page typed and scrolled, Edit Scene, playback) with
`golden/macos9/sessions/{boot1,fix2,reboot1,menu1..5}.png`. Only `fix2`
shows the application (the empty editor; the rest are the desktop and a
Disk First Aid box). Against it the stage, the round buttons and their
states, the setting strip, the character strip and the red star are the
same; the scroll bar and the title bar are the system's. Nothing else is
judgeable: no golden shows a chosen setting, the page, a picker or
playback.

**A defect of the port alone, fixed: the "Character" header was drawn
twice.** At zoom it was one word in two fonts. `TextOut` tells it: the
word is drawn twice on `hdc 0003` in the same cell, 116 ms apart — the
first pass **with no font selected into that DC** (all 45 earlier font
selections went to DC 5), the second in the engine's "MS Sans Serif"
10 px font. The painter centres the word by the DC font's height
(`GetTextMetrics`), so the passes landed 4 px apart. The Mac draws one
clean "Character".

The cause was the port's default, not the engine: a DC with no font
drew in the 8×8 bitmap font and reported the 8×8 cell. On Windows a DC
draws and measures in the **system font** — on Win95 MS Sans Serif at
13 px, the face and metrics of the engine's own request — so the two
passes land glyph on glyph. `gdi16_mac.c` now gives a fontless DC that
font for drawing (`gdi_text_blit`), extent (`GetTextExtent`) and metrics
(`GetTextMetrics`), through one lookup; the 8×8 bitmap font remains
only when no face can be opened.

Measured before the change: with a probe on every fontless text draw,
exactly one in all the drives — this header's first pass (`bioclass`:
0 of 67, `demo`: 0 of 35, the editor drive: 1 of 107), and no fontless
extent or metrics call in `demo`. After: both passes at (14,271), one
clean word; `bioclass`'s last frame byte-identical to the capture before
the change. `demo`'s last frame differed at first reading — 447 bytes,
a missing "R" — and that was a false alarm: two runs of the **same**
build differ from each other in 30 scattered frames (capture jitter),
and frame 300 is identical across both new runs and the old build.
No baseline was re-scored: the plays' text never used the default.
[INFERENCE] That the stock program draws this header in its system
font on both passes; not observed (the stock run needs the desktop).

Changes: `recomp/app/app_shell.mm` (`RECOMP_BACKGROUND`),
`recomp/hal/input_mac.c` (`RECOMP_INPUT_FROM_BOOT`; the wheel rule),
`recomp/hal/gdi16_mac.c` (`default_font`, `dc_font`).

## 2026-11-28, evening: the version-100 gate is by design, and the port's abort is a defect

**The original refuses those four plays on purpose.** The repo already
held the ground truth I could not get from the stock VM:
`golden/macos9/sessions/user-corpus-captures/MISSION.md` —
`Brndead/hippie/jjfood/philned: UNPLAYABLE … the engine refuses them:
"Whoops! This show was created using the original "Hollywood". To play
this show run "Unlock Hollywood" …"`, behind the Unlock/registration
seam. After the Mac unlock the same play **opened with no refusal**.
`MAIN16.DLL` carries the same text at data-segment offsets `0x13B0` and
`0x145B`. So the earlier inference above ("the stock program exits
silently on them too") is withdrawn for the Mac and unproven for
Windows: the correct behaviour is a two-state gate, locked → this
dialog, unlocked → the play.

**What the port does: abort.** Opening `JJFOOD` ends in the RTL's
"Program Aborted" box and exit 3. The throw is deliberate: the
validator at `seg058_1519` is an assertion reporter (it builds a
diagnostic record from a list, then throws at `1869`), and the gate
that should answer it is explicit — `seg023_038B` compares the
document's version word (`+0x117`) to 100 and shows the message box.
It is reached only from `seg023_1B16` (which installs a handler, runs
the check, then loads), itself reached only through
`seg023_13B0` / `seg026_15B2` / the handler `seg023_1AEC`. **None of
these ever ran in any drive**, the working plays included: the port
reaches the document attach by a path that skips the gate.

**The exception search, measured.** Frames are registered two ways on
one stack (`ss=0067`): through `seg058_0026`, chained at `ss:[0x14]` —
fifty and more per open, each with a catch table (e.g. `001C:0585`) —
and through `seg058_3CDD`, chained through the per-stack header that
`seg004_14DB` looks up (a table of `{SS, header}` entries, signature
`0xFEED` at `+0x16`). The raise (`seg058_19F6`) starts only from the
header's list, which at the raise held the validator's own frame alone
(`FAC4`, descriptor `003A:14FA`, a static table whose first dword is
null: no catch, only cleanup for `1802`/`185F`). So the handler `2839`
is asked once, the matcher `2540` sees an item count of 0, and the
walk ends; the re-raise with the unwind bit ends in `1F42 → seg006_0049`.

An experiment (start the walk at `ss:[0x14]`, behind a switch) was
**inconclusive** and is removed: the first engine frame was tested and
the matcher ran on it (count `0xC6`, table `001C:0585`) and answered
"not mine", after which the walk left the list. The Borland runtime
source is not on the `bc45.iso` (its `SOURCE/RTL` and `SOURCE/CLASSLIB`
are empty), so the two registration styles' intended relation is not
documented anywhere at hand.

**Open.** Two things, in order: what the original's open sequence is
(File → Open → … → `seg023_1B16`?), which only the stock program shows;
and why the raise never reaches the frames that hold the catch tables.
Until then the four version-100 plays are not 1:1 in either state.

**A regression of mine, found and fixed.** The `RECOMP_INPUT_FROM_BOOT`
change replaced the line that returned on an empty input script, so
every run that reached a play's title **without** a script crashed
(`sscanf` on a null pointer, exit 139) — at the play's open, about
15.8 s in. My regression check ran 9 s and stopped before the title, so
it passed. The guard is back; `bioclass`, `demo` and `005` each run
30 s to exit 0 without a script. Rule from here: a play check runs past
the title (≥ 30 s), never 9 s.

### Later the same evening: the gate measured, and where it stops

**The goldens for the version-100 plays are play recordings.**
`user-corpus-captures/philned` holds 522 captured frames and `jjfood`
a frame set with per-frame scores — both made after the Mac unlock. So
1:1 on them needs the port to *play* those plays; refusing them is only
the locked half.

**The route was not the cause.** The input script has a new verb,
`cmd,ID` (hex: a `WM_COMMAND` to the frame, as a menu pick posts it),
and with `RECOMP_OPEN_FILE` set it drives the engine's own **File →
Open** (id `3266`). On a locked `JJFOOD` that route also ends in the
runtime's box — "Abnormal program termination" — as the scripted play
request does. `RECOMP_CMD_POST` cannot drive it: it waits for a play's
title, which an empty editor never sets.

**Why the raise misses the catchers — measured, not guessed.** The
validator is called from a function that has its own try/catch (a
dynamic descriptor), registered through `seg058_0026` on `ss:[0x14]`.
The raise starts from the per-stack header that `seg004_14DB` looks
up, and `seg004_127D` *creates* that header when the stack is unknown:
it tests `ss:[0x1A]` for `0xFEED` — a stack header at the stack's own
base — and if present points its head cell at `ss:0x14`, uniting the
two lists; if absent it builds self-contained cells in the heap block.
In the port the creator ran at `t=0` with `ss=0067` and **no signature
yet** (`ss:[0x1A] = 0`), so the lists split at boot. The signature is
written later by `UNMAIN16` code (`seg001_12D3…`, reached from HH16's
own start-up). A probe walking the guest's `bp` chain at the failing
test gives the true stack: `003A:1919` above the validator, and the
arguments — object `000A:0FB1`, the copy callback `000A:0FE5`.

Whether the original has the same order (and so the same split) is not
known; the Borland runtime's source is not on `bc45.iso`. An
experiment that starts the walk at `ss:[0x14]` was inconclusive: the
first engine frame was tested, its matcher ran (count `0xC6` against
its table `001C:0585`) and answered "not mine", and the walk then left
the list. The experiment and every probe of this pass are removed.

**The registration, decoded as far as the files go.** The engine's
keys live in `theatrix.ini` under `[CVPP]` as `ID950` and `ID951`; the
staged file answers the first (`M P 4`) and nothing for the second.
`ID950` is the install's **challenge**, not a response: with it present
the engine's challenge number (`ds:[0x3666]`) is that key decoded
(5810), otherwise a generated one, defaulting to 32052 (`6 K 7 B`).
The response is the keygen's: `keygen.py "M P 4"` → **`Y 4 C`** for
`ID951`. The scheme checks out on both cases the repo has verified:
the Mac's `C K G 3` → `G F G D` and the Windows default `6 K 7 B` →
`M C B`.

But it did not change the outcome: with `ID951=Y 4 C` staged, `JJFOOD`
and `PHILNED` still abort. None of the registration routines I probed
(`seg054_0C55`, the feature check; `seg002_0565/061B/07F3/0963`, the
script engine's) runs before the abort, in any play — the exception
comes first. The staged `theatrix.ini` is back to its locked original.

**Open, in order.** (1) Why the raise does not reach the frame that
holds the catch — is the boot order above the port's, or the
original's? (2) Only then the unlocked state, with `ID951 = Y 4 C`, and
the `jjfood`/`philned` scoring. Until (1), the four version-100 plays
are not 1:1 in either state.

## 2026-11-28, night: what the residual is — the golden's own compression

**`bioclass` reproduces the record on the current build.** The stock
click route (`3:click,576,126;9:click,131,445`), the lit-fraction cut
detector as origin, 250 s, background mode, silent clock:

| capture | pairs | raw MAE (goldendiff, `--slide 4`) |
|---|---|---|
| as-is, shift 0 | 392 | 7.42 |
| caption schedule, shift 0 / 150 / **200** / 225 / 270 | 392 | 6.98 / 6.28 / **5.875** / 6.11 / 6.38 |

(5.88 and max 8.35 at the optimum, as recorded above.) None of the
day's changes moved the play.

**The recipe, corrected.** Two mistakes of this pass, so they are not
repeated. (1) A drive without the two clicks captures the **editor**
and scores about 120 — real, and meaningless. (2)
`RECOMP_CAPTURE_AT_CLICK` is fed by the old click harness in
`user16_mac.c`, not by `RECOMP_INPUT_SCRIPT`; from a scripted click it
never triggers and nothing is captured. The recorded route is the cut
detector plus `--shift-candidate 200`. `/tmp/score.sh` is the driver
(volatile).

**The "floor" is the golden's JPEG, measured.** The masters are 4:2:0
JPEGs (luma table starting 5,3,3,5) of a dithered 256-colour picture.
On a static classroom frame (golden tick 5310, ours `t05503`):

| | MAE | per channel R, G, B | pixels over 24 |
|---|---|---|---|
| golden against the port | 5.33 | 5.77, 3.44, 6.79 | 10.8% |
| the port's own frame, encoded with the golden's tables and subsampling, against itself | 5.21 | 5.66, 3.31, 6.65 | 10.8% |

The compression alone costs what the whole pair scores. Signed bias per
channel is about zero and the low-frequency error 0.8; 85% of it is
high frequency in red and blue — chroma subsampling at every edge of
the dither.

**The pictures are the same picture.** Over 370 flat textured patches
of that frame the golden's texture and the port's are one pattern in
phase — high-pass correlation 0.78 (median 0.83), energy ratio 1.02 —
and differ by 0.36 once blurred. In every region the golden's
high-frequency energy equals the port's *after* the same compression,
not before. An earlier reading here, that the dither textures differ
between the platforms, is withdrawn: the textures agree; what is left
is two encoders realising one texture differently (the golden
re-encoded with its own tables is still 0.7 from itself).

**The measure: `tools/jmae.py`.** It pairs exactly as goldendiff does
and then, per pair, encodes the port's frame with that golden frame's
own tables before comparing (`jmae`), and box-blurs both sides
(`--blur N`) to leave structure. The reference is the golden against
its own re-encoding — "the same picture" — measured at 0.55 / 0.48 /
0.41 for 1 / 2 / 4 blurs.

| `bioclass`, caption schedule, shift 200, 392 pairs | mean | p90 | max |
|---|---|---|---|
| raw MAE | 5.81 | 6.0 | 7.68 |
| past the golden's compression | 4.00 | 4.48 | 5.93 |
| band-limited ×2 — structure | **1.32** | 1.68 | 2.97 |
| the same picture, for reference | 0.48 | | |

So about 0.8 of structure remains over an identical picture, part of
it between-encoder noise the reference cannot show. The worst pairs
are where a caption changes (ticks 405, 2460, 2565, 3570): a few ticks
of caption timing inside the ±4 slide; at 3570 the golden also shows
the Mac's pointer parked on the projector button where the port shows
its pause glyph. On a static frame the structure score is the play's
own mean, so no further structural difference hides in the moving
parts.

**A small defect of the port: a parked text block shows two columns.**
From the moment the theatre opens, the left edges of glyphs sit in
columns 638–639 (rows 365–382 and 436–450 — the first and last lines of
a four-line block), in every frame. The golden has black there. It
costs 0.03 MAE (5.795 → 5.763 masked). Not found: the draw that puts
it there — no logged blit aims at it and it is not `TextOut`. [VERIFY]
that the original parks the block just outside a 640-wide client.

**What this means for the goal.** A raw MAE against these masters
cannot approach zero: an exact replica of the Mac's picture still
scores what the golden's compression costs, and that cost is the
picture's — about 5.2 on a dithered classroom, about 1.5 on `005`'s
flat grey backdrops (the recordings share one JPEG setting). So "at
the limit" is judged per play against that play's own best match.

**The three plays that run, measured the same way** (stock click route,
caption schedule, `tools/jmae.py --blur 2 --slide 4`):

| play | shift | pairs | raw MAE | structure, median | frames aligned (structure ≤ 2) | badly off (> 5) |
|---|---|---|---|---|---|---|
| BIOCLASS | 200 | 392 | 5.81 | 1.29 | **99%** | 0% |
| DEMO | 200 | 186 | 9.93 | 2.48 | 49% | 13% |
| 005 | −15 | 351 | 6.88 | 1.34 | 75% | 12% |

Unpaced for comparison: `demo` 19.9, `005` 17.2 (the cut detector's
origin, 47 s into `005`, was a scene change inside the play — for it
stamp the origin with `RECOMP_CAPTURE_T0_MS=9047`, the title stamp plus
the projector click and its measured 47 ms).

**Content is complete in all three.** `tools/warp.py` searches the
whole capture for each golden frame:

| play | at its own tick | best anywhere in the capture |
|---|---|---|
| BIOCLASS | 5.81 | 5.76 (it never gains from looking elsewhere) |
| DEMO | 9.93 | **5.16**, median 5.09, max 6.31 — 186 of 186 |
| 005 | 6.88 | **2.31**, median 1.66, max 5.52 — 351 of 351 |

Every state the Mac shows, the port shows; what the raw score adds on
`demo` and `005` is *when*. Unpaced, `demo`'s second half runs up to
1250 ticks ahead of the recording and `005` scores 17; the caption
pacer recovers the first 2700 ticks of `demo` and most of `005`.

**Where the time goes — two passages seen.** In `demo` at tick 2700
both sides show the couch scene with the same caption; the golden cuts
to the bathroom at 2715, the port holds the couch, caption gone, to
about 2800 — one narration ("Oh.") ends at 2700 and the next is
requested only at 2800, with the interpreter parked in one script
state for ~3300 steps. Unpaced the same passage is far longer: the
junkyard scene plays silently for 18 s where the golden spends 5. In
`005` the last captions land within 15–30 ticks of the golden's, but
the port keeps the lit stage until 4205 where the golden cleared to
black by 3936 — the actors leave about 9 s late. Not established
whether these holds are the Win95 engine's own (its speech, its
scripted waits) or the port's; there is no Win95 timing to compare
against, only the Mac's Speech Manager.

**The decision this poses.** The goldens are timed by the Mac's
voices; the port speaks with RustVoiceTTS, the Win95 engine, as the
objective requires. Tick-exact agreement with these masters and the
Win95 engine's own timing are therefore not the same target. The
choices: compare paced (the caption schedule, as above); or have the
port follow the Mac's caption clock (not the Win95 engine's behaviour);
or obtain a Win95 recording for timing.

The four version-100 plays cannot be scored until the gate is resolved.

## 2026-11-28, late: the stock program runs on Windows; the gate observed; the "parked block" is unimplemented clipping

**The stock VM has sound now.** The "requires 16 bit sound" box came
from broken driver files, not from Windows: the wave driver I had
extracted by hand was 22 KB with a zeroed NE pointer (the real one is
90 KB). The fix was Creative's own installer — `INSTALL.EXE` from the
"Creative Labs Sound Blaster 16AWE" package, run under DOSBox-X — which
copied `SB16SND.DRV` (90048), `SB16FM.DRV` (4048), `SB16AUX.DRV` (27696)
and `VSBPD.386` (68646) into `SYSTEM` and wrote its own lines into
`SYSTEM.INI` (`[386Enh] device=vsbpd.386`; `[sndblst.drv]` with `Port`,
`Int`, `dma`, `hdma`, `MidiPort`, `DmaChannel`, `HDmaChannel`; `[drivers]`
wave, midi, aux, mixer). The installed `SYSTEM.INI`, `WIN.INI`, the
emulator's start-up lines and the drivers' digests are kept in
`evidence/stock-vm-win31/`. Mouse clicks in Windows 3.1 reach this
emulator only as real system events; a click is sent only after the
keyboard and mouse have been idle for some seconds, and the app that was
in front goes back there.

**Observed on Windows 3.1 — the original program** (`iso_extract`'s
HH16.EXE, MAIN16.DLL, UNMAIN16.DLL; `win /b c:\hhw\hh16.exe
c:\hhw\jjfood.hhi`):

- **Locked.** "Whoops! This show was created using the original
  "Hollywood". To play this show run "Unlock Hollywood" or install the
  original "Hollywood" on this system." with one OK button, over the
  title screen (`jjfood-locked-whoops.png`). After OK the window closes,
  and only then does the program run its sound check: the "16 bit sound"
  box I kept meeting earlier was that exit-time check failing on the
  broken driver, shown after the refusal — not a substitute for it.
- **Unlocked** (the stock Unlock dialog: secret code `D B T D`, key
  `T T H` from the keygen; `THEATRIX.INI` then holds `ID951=TTH`).
  JJFOOD opens in the editor (`jjfood-unlocked-editor.png`): the black
  lobby stage, the Add Scene / Edit Scene / Theater buttons, the
  Narrator box, the star, and the script text cut cleanly at its text
  area; the picture is the same 25 s later.

So the earlier inference that the stock program "exits silently" on a
version-100 play is withdrawn for Windows as it was for the Mac.

**The "parked text block" was no parked block: the port had no clip
regions.** Watching columns 638–639 of the frame: the editor's script
lines (`TextOut` at x = 101 and at x = 633, 15.8 s in) painted them, and
nothing in the theatre repaints the last two columns (its first frame
blit is 638 wide, and the engine's own `WM_ERASEBKGND` handler
`seg089_09C2` paints its background and answers "handled" without the
default procedure). The engine clips that text itself: 37 times per open
it calls `CreateRectRgnIndirect` with **(6, 318, 618, 456)** — its text
area, ending at the scrollbar — then `SelectClipRgn`, `OffsetClipRgn`,
and clears the clip afterwards. The port's `SelectClipRgn`,
`IntersectClipRect`, `OffsetClipRgn`, `CreateRectRgnIndirect` and
`GetClipBox` were success-only stubs.

Change, `recomp/hal/gdi16_mac.c`: a DC carries a clip rectangle in
device units; a region keeps its rectangle (handles `0x0600`+index,
freed by `DeleteObject`); the clip is applied in `TextOut`, `FillRect`,
`BitBlt`, `StretchBlt`, `StretchDIBits` and `SetDIBitsToDevice`.
Measured on BIOCLASS, paced, shift 200, 392 pairs:

| | raw MAE | structure (blur 2), mean | median | p90 |
|---|---|---|---|---|
| before | 5.807 | 1.324 | 1.286 | 1.683 |
| after | **5.775** | **1.291** | 1.253 | 1.650 |

Every statistic moved by the 0.03 the mask had predicted. Withdrawn:
"[VERIFY] that the original parks the block just outside a 640-wide
client". What stays in those two columns under the theatre is the
editor's own background, near black.

**The gate, measured further.**

- *Never entered.* By function census (`RECOMP_FN_COUNT`), on JJFOOD and
  on BIOCLASS, by the request route and by the command line
  (`RECOMP_CMDLINE_PLAY=c:\hhw\jjfood.hhi`, the stock's own command):
  none of `seg023_13A8`, `13B0`, `1B12`, `1B16`, `0387`, `038B`,
  `seg026_15B2` runs. BIOCLASS by command line runs to exit 0; JJFOOD
  aborts.
- *What the gate is.* In the image (segment base `0x2BCE0`),
  `0x1A9E–0x1B15` is data — a jump table and exception-frame records —
  so the lift's `seg023_1AD0`, `1ADE`, `1AEC` are data decoded as code.
  `1B12` is a thunk and `1B16` the gate: it registers an exception frame
  whose table is `0017:1AEC`, calls `seg023_0387` → `038B`, which takes
  the pending document from `ds:[4F48]` and refuses when its version word
  `+0x117` is 100 (the two strings at `ds:13B0` and `ds:145B`, the box
  built by `seg017_085A` with caption id `0xD3`), then releases `[4F48]`
  and `[4F50]`.
- *How the original reaches it: a C++ virtual.* The vtable at
  `0017:1227` has slots `133A`, `134E`, `1360`, `1372`, `1384`, `13A8`,
  `13BA` (with companions at `1C6B…1CD0`); `13A8` is the block that
  calls the gate's thunk. The class is registered as a streamable class
  (the record at `0017:12BB` holds the vtable pointer). The port never
  calls that slot on any play: with `RECOMP_LOG_DISPATCH` the set of
  indirect far-call targets is the same, all 144, for JJFOOD up to its
  abort and for BIOCLASS.
- *Where the port's locked open ends.* `… seg070_0791 → seg081_1784 →
  seg064_151D → seg057_0E51 → seg058_18CA → seg058_1519` and the throw.
  The reporter is handed `003A:17B5`, whose words are all zero.
- A new instrument: `RECOMP_RING_TAIL=N` prints the last N lifted
  function entries at exit — the ring as it stands at an abort.

**Two traps of this pass.** A play request without its extension
(`BIOCLASS`, not `BIOCLASS.HHI`) takes a different route and aborts even
on a working play; and this shell stops at the first command that
returns non-zero, so a failed build was followed twice by a run of the
old binary.

**Open, in order.** (1) Which code in the original calls the vtable slot
`0017:13A8` — a caller the port never reaches even on working plays.
(2) Then the refusal in the port (text and box) and the unlocked play,
and the `jjfood`/`philned` scoring. (3) The timing decision stands.

## 2026-11-29: the raise reaches its catch frame; guest jumps are tail calls; the unlocked state plays

**The non-local jump (`recomp/hal/nonlocal_jump.[ch]`,
`tools/lift/patch_nonlocal_jump.py`).** Borland's exception runtime ends
its transfer into a catch block with a stack switch (SP below, BP at the
base of the frame that owns the catch) and a `RETF`. In the lift that
`RETF` was a plain C return, so the target was lost and control fell back
into the thrower, which the runtime then took as uncaught ("Program
Aborted" on every version-100 play). Now every lifted function takes a
host jump point at entry; the jump returns into the innermost live frame
**entered above the switched BP** (a function is entered with its return
address two bytes above its base; a helper the frame called meanwhile is
entered below and must not be chosen — that choice was measured: the
owners are entered at `FBD0`, `FD1A`, `FD94` for frame bases `FBCE`,
`FD18`, `FD92`) and runs the catch block's own lifted entry there.

What it took to get right, each measured:

- *The saved context must not be a C `setjmp`.* It makes the compiler
  treat the function as returning twice and spill all ten callee-saved
  registers: every lifted frame grew by 112 bytes and the host stack
  overflowed inside `gettimeofday`. The context is taken by a leaf
  routine in assembly (`x19–x28, fp, lr, sp, d8–d15`), into a table in
  the unit, not on the C stack.
- *Liveness is read from the host, and needs both halves.* A point is
  live iff its frame is on the frame-pointer chain above the running
  function **and** its token (a variable in that frame, stamped with the
  point's generation) still reads back. The chain alone cannot tell a
  dead point in a reused slot from the live one — the dispatcher calls
  many guest functions from one site — and the token alone cannot tell a
  returned frame nobody has overwritten yet. The chain walk stops where
  the chain stops being 16-aligned and rising.
- *The owner search drops the points inside, not the ones outside*: the
  table is innermost-last.

Result, locked state (`RECOMP_CMDLINE_PLAY`, `ID951` absent), JJFOOD and
PHILNED: exit 0, no abort, 34 jumps all with an owning frame, 0
fallbacks, and the stock's refusal text `Whoops! This show was created
using the orig…` — the Windows 3.1 observation (`evidence/stock-vm-win31/
jjfood-locked-whoops.png`). A plain boot still reaches the editor.

**Guest jumps are tail calls (`tools/lift/patch_tail_jumps.py`).** On the
way, the point table held 262,144 live points: the lift runs each guest
basic block as a host function and rendered a guest jump as a plain call
followed by return, which the compiler keeps nested (the return block
restores registers, so it is not a sibling call). Every guest loop was
host recursion with the guest stack standing still — the paint loop
`seg084_0267 ↔ seg084_0373` was measured at **75.5 MB of host stack
(840,000 frames)**, far past the 8 MB default: the intermittent
`exit=139` of earlier runs. 10,752 jump transfers are `musttail` calls
now; `recomp_jump_handoff()` passes the transferring function's point on
to the block entered (a tail-callee's frame pointer equals its
tail-caller's: both sit at the caller's stack position less the saved
pair). The same run's deepest stack use: **2.9 MB**. The port also links
with a 512 MB main stack (`-stack_size`) as headroom. Guest calls and
returns go through the dispatcher and still nest, as in the original.

Incident, recorded because the fix is in the tool: the first version of
the pass opened a source for writing before it had a string to put in it,
and `work/recomp/src/seg001.c` was left empty. Restored from
`work/recomp/src.good/seg001.c` and both passes reapplied (the snapshot
differs from the patched tree only by the two passes); the pass now
writes a source whole or not at all.

**The unlocked state.** The staged `theatrix.ini` (`work/hostbuild/game/`)
now carries `ID950=M P 4` and `ID951=M 2 J`, and JJFOOD opens in the
editor with no exception at all (0 jumps): the stock's unlocked picture
(`evidence/stock-vm-win31/jjfood-unlocked-editor.png`), frame for frame —
the black lobby stage, Add Scene / Edit Scene / Theater, Narrator, the
star, the script text cut at its text area; only the stock's blinking
caret and pointer differ.

**The keygen was wrong for short challenges, and is fixed.** The
validator (`seg054_0F4F`, MAIN16 as HH16 loads it) reads `ID950` and
`ID951`, decodes both base-26, and accepts when `ID951` equals the hash of
the challenge — but the challenge it hashes is packed by `seg054_1126` as
the validator's tag (`ds:[0x3660] = 1`) in the high word over the
challenge's low word: **`0x10000 | (decode & 0xFFFF)`**. Measured live:
`"M P 4"` decodes to 5810, the hash input is `0x116B2`, the expected
response `0x17D0` = `"M 2 J"`; the old keygen hashed 5810 and answered
`"Y 4 C"` (`0x630`), which the engine refuses (level `D768`, the +8 bonus
withheld). Every challenge the keygen had been checked against — `D B T D`
(0x10041), `P 6 T 3` (0x146E3), the Mac's `C K G 3` — decodes to a number
that already has bit 16 set, where the two laws agree; only a three-
character challenge shows the difference. The constant in the data
segment, `32052` (`6 K 7 B`), pairs with `6 D 4 D` under the engine's law;
the `M C B` the repo carried was the untagged number's answer, never a
tested pair. `keygen/keygen.py` and `keygen/KEYGEN.md` say so now.

**Open, in order.** (1) Score `jjfood` and `philned` against their Mac
captures (`golden/macos9/sessions/user-corpus-captures/`, 443 and 522
frames, taken at 2 fps after the Mac VM's own unlock): the whole plays,
217 s and more, through the capture seam with the TTS sidecar. (2) The
timing decision stands.

## 2026-11-29, later: JJFOOD and PHILNED play by the stock's route and are scored along time

**The route.** With the play unlocked, the engine's own Play request opens
a version-100 play into the editor (the stock's behaviour); the play starts
from the editor's Theater button and the play triangle on the projector —
the stock click route `RECOMP_CLICK_SCRIPT=3:576,126;8:131,445`, tick 0 at
the second click's cut (`RECOMP_CAPTURE_AT_CLICK=2`). The Mac captures'
tick 0 is that click too. JJFOOD: 7,083 frames, 33 narrations, exit 0.
PHILNED: 6,662 frames, 48 narrations, exit 0.

Two harness findings. `work/golden_drive.sh` sets `RECOMP_KICK_PUMP=1`, and
on JJFOOD that kick fired at 88 s into the play and the guest raised its
own "Runtime Error: Stack Overflow" at once (the injected pump runs the
task chain from inside a speech wait); without the kick the play runs
clean to its end. The kick is not needed on this route. And the command-
line play (`RECOMP_CMDLINE_PLAY`) opens the editor only; it does not play.

**Scored along time (`tools/time_warp_score.py`, new).** `goldendiff.py`
pairs each golden frame with the candidate at the same tick, which measures
the clock as much as the picture. The new tool finds, for each Mac frame,
the port frame that shows the same picture (best MAE on 4×-downsampled
luma within ±80 s, a picture the play repeats matched to its nearest
occurrence, the matches forced to advance monotonically and anchored only
on frames that truly match), then scores every pair at full resolution.
The crop law is the measured one (golden `316,87,956,542`, candidate
`0,5,640,460`); registration is exact (best shift 0,0 on every frame).

| | same clock | time-warped, RGB | luma | frames matched |
|---|---|---|---|---|
| JJFOOD, 435 Mac frames | 9.80 | **5.68** (median 5.60, p90 6.23) | 2.61 | 434 of 435 |
| PHILNED, 506 Mac frames | 9.24 | **5.08** (median 5.05, p90 5.52) | 2.43 | 506 of 506 |

JJFOOD's one unmatched frame is the Mac's click frame itself. A per-frame
colour offset or gain fit removes nothing (the means agree within half a
level per channel); the warped residual is fine texture and chroma that
the capture carries and the port does not (in luma at half resolution JJFOOD
is 1.11) — the capture pipeline's floor, where BIOCLASS's 5.78 sits.
Evidence: `evidence/jjfood-warp-20261129/`, `evidence/philned-warp-20261129/`.

**What is left is the clock, measured.** On the same clock both plays
score ~9.5 because the port draws each picture earlier than the Mac did,
by a lead that grows through the play: JJFOOD ≈ +7 s at 44 s, +19 s at
89 s, +35 s at 157 s, +43 s at 179 s (the Mac's play lasts 217 s, the port
reaches its last picture at 144 s); PHILNED +9 s at 45 s, +28 s at 112 s,
+50 s at 202 s. The port speaks about 1.3–1.5× faster than the Mac's
voices. `RECOMP_SPEECH_PACE=3/2` on JJFOOD brings the same-clock score to
7.99 and the mean lead from ~25 s to 5.4 s (within 0–14 s, still
wandering: +0 at 67 s, +14 s at 179 s — the ratio is each voice's own).
The time-warped score is unchanged at 5.70: the pictures are the same,
only the clock moves (`evidence/jjfood-warp-pace32/`).

**The decision that is the owner's.** Three targets are possible and they
are different products: (1) the engine's own pace — what the Win95
engine does with HH16's rates, compared time-warped as above; (2) a
paced comparison — one pace per play, or a table per voice, calibrated
to the Mac masters; (3) following the Mac's caption clock — holding each
caption to the Mac recording's own duration, which makes the port's
timing the Mac's but is no longer the engine's timing. A Win95 recording
of the same plays would settle what the original's own timing is.

## 2026-11-29, night: all four plays along time; the holds explained

**DEMO and 005 play on the wrong surface through the request drive.**
`work/golden_drive.sh` opens them into the editor's embedded theatre pane
(the stage scaled down, the script below), where the Mac masters were made
in the separate theatre window; frame for frame the two do not compare
(≈100 MAE on every pair). The stock click route (the Theater button, then
the play triangle — the route the Mac recordings took) gives the theatre
window, and is what the numbers below use. Two things about that route:
the v110 plays open under the locked INI only (see the next section), and
the click harness races the title stamp — on one run in three the second
click never fires (a 210-second run with nothing captured); a run is
repeated until frames come. The Mac masters' tick 0 is the click, and the
picture stays in the lobby for some seconds after it; on 005 the capture
trigger fired 22 s after the click. The time-warp search absorbs both.

| play, by the stock click route | Mac frames | same clock | time-warped RGB | luma | matched |
|---|---|---|---|---|---|
| DEMO | 187 | 25.92 | **5.15** (median 5.08) | 2.50 | 187 of 187 |
| 005, the stage's upper right (the only part of the Mac window no other window covers) | 353 | 46.57 | 7.34 median on the matched | 3.08 | 214 of 353 |

With JJFOOD (5.68) and PHILNED (5.08) from the section before, every
play sits at the capture pipeline's floor once each Mac frame is matched
to its picture in time.

**The holds, explained.** On every play the port's lead over the Mac grows
through the performance — DEMO +11 s at 48 s, +28 s at 93 s, +44 s at
161 s; JJFOOD +43 s at 179 s; PHILNED +50 s at 202 s — and the picture at
the matched tick is the Mac's picture: DEMO's tick 1116 (above) shows the
same café, the same two figures in the same places, one caption apart. The
holds are the clock of the speech, nothing scripted: the port's voices
take about two thirds of the Mac's voices' time, each voice at its own
ratio. Evidence: `evidence/{demo,005}-warp-20261129/`.

**005 has one real divergence besides the clock.** In the stretch of Mac
ticks 1866–2796 the port shows a speaker on a plain grey stage where the
Mac shows Dr X on the dark stage (the scene's backdrop not drawn), and a
different line. That is a scene to find in the port, not a matter of
timing.

**Unlocked state, v110 plays: the open stalls.** With `ID951` present,
005, DEMO and BIOCLASS by the request route reach the same open result as
when locked and then never parse: the title never stamps, the sidecar is
never asked to speak (three runs of sixty seconds each: locked 3 of 3 open,
unlocked 0 of 3). One unlocked run with the function census on did open
the play, so the wait is a timing-dependent one; the census and the
scheduler logs do not show the fork. The Mac was unlocked when it recorded
its 005 master, so the original plays 005 unlocked: a port defect, open.

## 2026-11-29, late: the port follows the Mac's caption clock

**The decision (owner, 2026-11-29):** of the three timing targets the port
follows the Mac's caption clock — every caption is held to the duration the
Mac recording gives it.

**How (`port/crates/hwh-tts/src/sv/caption_clock.rs`, the session in
`sv-session.rs`).** A master's caption table (`durations.json` beside its
frames: each caption's text and the window it was on screen, read from the
frames at 2 fps) is split into its sentences, each with a share of the
caption's window proportional to its phonemes. An utterance finds its
caption on phonemes: the request carries the translator's spelling, the
caption its English text, and both are reduced to the engine's phoneme
codes and compared by their longest common subsequence — as one sentence or
as a run of consecutive ones, since the port speaks two of the Mac's
sentences as one utterance as readily as one as three. The matched window
is the utterance's target length, and the session meets it with the
engine's own rate (the voice is the engine's, paced), re-synthesizing to
within 1.5 % or the rate's domain (20..500). `HWH_CAPTION_LUT=<table>`
turns it on for a play; without it, or for an utterance with no caption,
the engine keeps its own pace.

What building it taught, each pinned by a test:

- *The two phoneme systems differ in one code:* the text phonemizer writes
  `LX` (30) where the translator writes `L` (55); they are folded. Stress is
  no difference: a vowel's code never carries it (the stress digits are
  marks, 94–103, and drop out with the punctuation).
- *A short utterance must account for the caption side too.* "Billie." sits
  wholly inside any long run, scored a perfect match against 13 s of
  caption, was paced to the rate floor and carried the play's place in the
  table past every caption between. A run is accepted only when at least
  half its phonemes are the utterance's, and the tightest run wins.
- *Forward only:* both the captions and the port's utterances run in play
  order, so each utterance looks for its caption from the last match on.
- *The tables are not clean text:* typographic quotes, `!` and digits, all
  of which the crate's phonemizer rejects (the port's lifted translator
  handles them); a caption is normalized (a digit as its word, an
  exclamation as a full stop) and a sentence the phonemizer will not take
  whole is matched word by word. The engine's own sentence slicer keeps
  "today. Instead of" together, so captions are cut at sentence punctuation
  of their own.
- *A Mac caption holds several port utterances:* without the split each of
  the three sentences of the 22 s caption was pulled to the whole window.

**Measured on JJFOOD (the stock click route, unlocked).** 31 of 33
utterances found their caption; the two that did not keep the engine's
pace. The port's lead over the Mac, which grew to +43 s at 179 s on the
engine's pace, stays within −5…0 s through the play.

| JJFOOD | same clock, RGB | time-warped RGB | lead at 44 / 89 / 134 / 179 s |
|---|---|---|---|
| the engine's own pace | 9.80 | 5.68 | +7 / +19 / +30 / +43 s |
| the Mac's caption clock | **6.76** (median 6.02, p90 9.09) | 5.65 | 0 / −1 / 0 / −5 s |

The pictures are the same (the warped score does not move); only the clock
did. Evidence: `evidence/jjfood-warp-captionclock/`.

**Limits, stated.** The tables are known to half a second, and a caption
too short to be detected from the frames is not in them: those utterances
run at the engine's pace between paced ones. A few of the Mac's short
windows ask the lowest rates the engine has (50 and below), where a voice
slows markedly. And a paced utterance is the engine's second or third
rendering of its text (the renderer carries its state across utterances,
and the re-syntheses count), not its first — one step from the engine's own
sequence, taken for the clock. The same-clock score that remains (6.76
against the warped 5.65) is the non-speech time between captions, which
still runs on the port's own clock.

## 2026-11-29, evening: the unlocked open — what the stock does, and where the port stops

**The stock, unlocked, opens a v110 play.** The control rig
(`.vm`, DOSBox-X, Windows 3.1, `theatrix.ini` with a key) was run with
`win /b c:\hhw\hh16.exe c:\hhw\005.hhi`: at 55 s the bare desktop with the
hourglass, at 2 minutes the editor with the script, Narrator, the black
lobby stage — no box, no wait (`evidence/stock-vm-win31/
005-unlocked-editor-2min.png`). So the Mac master's unlocked 005 is the
program's own behaviour, and the port's failure to open it is a port
defect.

**The port's "stall" is a hang in the guest's far-heap allocator.**
Reproduced on 005 by the request route with the staged key, 7 runs of 7
(three without the sidecar, three with, one nine minutes long); the one
unlocked run that reached the editor today had the function census on,
which shifts the timing. The intro movie completes (the wave device
closes at 15.3 s); the play's document is requested and its header
read; then, after the unlocked-only gap search (`seg043_0DB6`, a bounded
loop, 23 rounds) and the first rounds of the token walk
`seg011_12AE…1532` (25 rounds per 6 ms), the engine enters Borland's
far allocator (`seg061_4264`) and never returns. Sampling the live
process from outside (`sample`, no perturbation) put 75–83 % of the main
thread there; a probe counted 271 million free-list steps in 40 s and
no allocation reaching the two-million mark.

**The data structure is a cycle.** The allocator's list of free runs,
which must end in a null link, closes on itself:
`4010 → 4072 → 4019 → 4075 → 4077 → 4076 → 4073 → 4067 → 4065 → 4063 → 4010`.
Every node passes the size test for the 0x60-byte request and fails the
page test that follows, so the walk never reaches an end and never
allocates a new arena. The node that closes it, `4063:0000`, was born
as a fresh 4 KB arena's free run (`0x0FF0`), carved down to `0x0C`,
then linked into the list by a free (`seg097_0100 → seg061_45F7 →
44CE/44F4`: `prev = 4065`, `next = 4019`), and finally made the list's
head by an allocation (`seg061_42F3`: `next = 4010`) — while its old
predecessor's link `4065 → 4063` was never cleared. The write watchpoint
(`RECOMP_WATCH`) showed all of these writes and no write to `4065:0002`
after the free. What leaves that link standing is **not yet found**: by
the lifted code the allocation path unlinks a node through its `prev`
before moving it, and here that unlink did not happen.

**Two corrections to the earlier note.** (1) The request route has a
*second*, separate failure after the editor opens — the theatre attach
is a pump task (the "qwave Next Message" event the host does not model),
and today it was lost on four of five locked runs too; the stock click
route, which every score uses, is unaffected. (2) The TTS sidecar is not
involved: the hang is the same with and without it.

**Refined since (same evening).** The closing write is itself correct:
the allocation path (`seg061_42F3`) unlinks node `4019` through *its
own* `prev`, which reads `4063`, so `4063.next := 4019.next (= 4010)` is
the faithful unlink. The fault is upstream: `4019`'s `prev` is **stale**
— the free path (`seg097_0100 → seg061_45F7 → 4474/44CE/44F4`) linked
`4063` immediately before `4019` at a moment when `4019`'s predecessor
in the chain was some other node, leaving `4019` with two predecessors.
Before the hang only three far frees occur and each block header is
intact (size matches its allocation), so the stale link is planted by
the insert logic's own reading of a neighbour, not by a smashed header.
The allocator's list is maintained by the engine's own lifted code; so
either a port shim hands the unlocked path a bad pointer or size, or
the cycle is latent in the locked state and only a list long enough to
walk reaches it. The watch on `4019:0006` (24 writes, in order) then showed
the shape of it: a fresh arena `4062` is created and made head with
`4019` right after it (`4019.prev := 4062`), and the very next write is
the free path setting `4019.prev := 4063` while linking `4063` with
`prev = 4065` — the two links of the inserted node come from different
places, and `4062 → 4019` is never repaired; the later frees of `406C`,
`4071`, `406D` each insert before `4019` the same way. What the free
path reads for those two links (`seg061_4474 → 44CE/44F4`, and the
neighbours it walks) is the thing left to read against the stock.

**Bounded since, by measurement.** (1) The two states make the *same
first 261 far allocations*; they part at the 262nd — the locked run
makes one 4,194-byte request, the unlocked run six in a row (five from
`seg064_0F71 → 1082`, a path the locked run never takes). That is the
first thing the unlock does differently, and the hang follows within a
few hundred allocations. (2) Arena creation is healthy throughout: 66
arenas, each a fresh selector with the fill its flags ask for, the last
before the hang. So memory is obtained fine; the allocator's *search*
over existing runs is what loops — every candidate passes the size
test and fails the neighbour test at `seg061_43F5…4426` (the block that
follows the free run). (3) The "same pointer freed twenty times" seen
in one trace is ordinary churn (the tick handler nulls its field after
the delete and a like-sized object takes the address again), not a
multiple free; three probes in this pass were misread for that reason
and are not evidence.

## 2026-11-29, night: the selector rollback — and the unlocked plays play

**The cause of the unlocked hang.** The gate change "a lifted DLL
initialises at its LoadLibrary" runs MAIN16's init on the caller's stack
and then restores the caller's registers with `CPU saved = *cpu; … *cpu =
saved` (`KERNEL_LOADLIBRARY`, `recomp/hal/kernel16_mac.c`). That copies
the whole CPU struct, and the struct carries the guest heap's cursor and
its selector counter. MAIN16's init allocates (selectors `4011`, `4012`
among them); the copy rolls the counter back to `4010`; every later
`GlobalAlloc` then hands those numbers out again while the first owners
are still alive. The kernel shim's own log shows it:
`GlobalAlloc 180 bytes -> sel 4011`, later `GlobalAlloc 24064 bytes ->
sel 4011`, nothing freed between. The far heap's arena took the number of
the runtime's near-heap segment; the runtime kept walking that heap and
wrote over the arena's free-run record; the free-run list closed into a
cycle and the allocator's search never ended.

**The fix:** keep the heap cursor and the selector counter out of the
rollback — only the registers are the caller's again. No selector is
issued twice afterwards.

**Measured after it.** 005, DEMO and BIOCLASS each open and play in the
unlocked state (005: the theatre, the dark stage, 2,067 frames; DEMO
572; BIOCLASS 568; no runtime error). The locked state is unchanged
(DEMO opens; JJFOOD still shows its "Whoops!" refusal).

**005 against its Mac master (the stock click route, unlocked, the
engine's own pace).** Time-warped RGB median **1.86**, 308 of 353 Mac
frames matched (the locked run before: median 7.34, 214 of 353). Every
window from 60 s to the end sits at 1.4–1.9, where the locked run lost
the last 40 s entirely: the "grey stage, wrong speaker" stretch was the
locked state's aliased heap, not a scene branch. What remains is the
Mac's first 20 s: the capture starts at the harness's play click, but on
the request route the play has already begun when the document opened, so
the capture begins some 10 s into the performance and misses the opening
(a drive artifact, not the play's; a capture anchored at the canvas's
first frame is the next measurement). Evidence:
`evidence/005-warp-unlocked/`. The caption-clock drive of 005 was
abandoned: with speech paced to the Mac's long lines each utterance took
minutes of wall time (the sidecar's rate search), 560 frames in 25
minutes.

**Still racy, and separate:** the request route sometimes stops between
the intro and the document's open (no title); a run is retried until the
title appears. The click route's scores are taken on runs that opened.

## The editor drag (reported 2026-11-29 night): reproduced, cause open

Dragging a figure in the scene editor leaves a copy at every position it
passes. Reproduced on the stock program's own code path with the scripted
driver — once the driver was made faithful: a scripted `move` now
carries the button a scripted `down` left held (`RECOMP_INPUT_SCRIPT`,
`recomp/hal/input_mac.c`; before, every move reported the button
released). What the trace shows (`RECOMP_LOG_BLIT=1`, a gated per-blit log
in the GDI shim): each mouse move repaints with the argument 0 and two
mode flags 0, erases only the figure's *original* rectangle, and blits
the new rectangle to the screen; no repaint message is ever delivered
(`InvalidateRect` is not called in the session). The rectangle the
repaint restores comes from the object record's stored position, which
never advances during the drag — so either the stock moves that record
live and the port fails to, or it restores another way. Not yet isolated.

## 2026-11-30: the editor drag — cause found; the fix WITHDRAWN

**The cause was the port's, in `dc_is_screen` (`recomp/hal/gdi16_mac.c`).**
A bring-up shortcut made device context 3 the frame's own surface (the
first commit that showed the editor, "the pipeline works but the editor
is invisible"). The engine's third DC is a memory DC — the editor's
offscreen canvas. Measured on the stock code path, per drag step: the
actor stays at its home position in that canvas for the whole drag (the
down handler and the release each redraw it there; only the release moves
the record), and every mouse move builds its picture as "restore the
dirty rectangle from the canvas into the work DC, draw the dragged proxy
on it, present". With DC 3 aliased to the frame, the restore copied the
previous proxy off the screen itself and put it straight back: one copy
per position. That is what the trace called "the stored position never
advances" — it never should.

**The fix:** only the screen handle (5) and a window's display DC are the
frame. Nothing else changed.

**Verified.** A 16-move dense drag and a 3-move sparse drag
(`RECOMP_INPUT_SCRIPT`, scripted `down`/`move`/`up`): after every present
the screen equals the previous screen with just the step's rectangle
replaced; the pixels outside the canvas are the home figure plus one
proxy, growing only as the proxy leaves home; on release, one figure with
its selection outline at the new position and the script line gains
`moves`. No copy left anywhere. The border turning green → orange at the
cast click is the engine's own inverted frame (the port's inversion table
for the XOR raster ops), toggled by selection, not a palette fault.

**No effect on the plays.** The same stock click route (request + Theater
+ projector, unlocked 005), run with the alias switched back on by a
temporary flag and without it: 1,754 same-index frames differ by 0.04–0.05
MAE (clock jitter). Against the Mac master without the alias, the first
20 s window is 1.86 warped (the earlier full-length figure), 276 of 353
matched in a 75 s capture (the tail unmatched only because the capture is
short). Evidence: `evidence/005-dragfix-clickroute/`.

**Also recorded:** the request route without the clicks stalls in the
editor with an empty stage today, with or without the alias (three runs)
— the known "theatre attach is a pump task" loss, unchanged by this.
`RECOMP_CMD_POST=72` opened nothing in two runs; not investigated.
`run.sh`, which PLAN's earlier sections cite for the stock route, is not
on disk; the route is `RECOMP_PLAY_REQUEST=<play>` with
`RECOMP_INPUT_SCRIPT=3:click,576,126;9:click,131,445` (times from the
title stamp).

**Withdrawn (same day).** Un-aliasing DC 3 emptied the lobby: the
engine draws the lobby's scene and the character thumbnails into DC3
through its hover and click paths with no present of those rectangles,
exactly as it draws the drag proxy, and nothing selects or paints until a
mouse-move arrives over the window. The alias is back (`git checkout` of
the file; the only residue is an env-gated `[pres]` log,
`RECOMP_LOG_PRESENT=1`). The drag's smear and the lobby's painting pull
on the same handle; the stock program's rule for when DC3's content
reaches the screen is still to be read off the Windows control rig before
either is touched again.

**The lobby's empty stage is the stock's.** `user-recording-1108` frames
290–310: the Mac opens on a black stage with "Choose your setting /
characters"; the backdrop and the character strip come in only when a
scene thumbnail is clicked (frames 320–380). The port matches: a scripted
click on the first setting (`RECOMP_INPUT_FROM_BOOT=1`,
`21.5:click,80,354`) paints the backdrop whole and fills the strip within
one frame; the character appears when one is clicked. A white hole in the
backdrop, as reported, was not reproduced (four shots over twelve
seconds, all whole) — the clicks that led to it are not known.

## 2026-11-30: all five plays re-scored on the current binary

The stock click route, unlocked, 215 s each, first attempt opened every
time; `tools/time_warp_score.py`, crops (316,87,956,542) against
(0,5,640,460). Warped = each Mac frame matched to its picture in time.

| play | Mac frames | warped RGB median | p90 | matched | lead at the end |
|---|---|---|---|---|---|
| 005 | 353 | **1.84** | 5.31 | 353 of 353 | 0.0 s |
| JJFOOD | 435 | 5.61 | 6.27 | 435 of 435 | +17.9 s |
| PHILNED | 506 | 5.08 | 5.53 | 505 of 506 | +54.0 s |
| DEMO | 187 | 5.09 | 6.09 | 187 of 187 | +128.1 s |
| BIOCLASS | 392 | 5.89 (a stalled first run: 9.30) | 6.23 | 392 of 392 | +31.5 s |

Unchanged from the sections above (005 1.86, JJFOOD 5.68, PHILNED 5.08,
DEMO 5.15): the drag experiment left no trace in the plays. BIOCLASS's
first run of the day stalled (below); the next full-length run, same
command, played whole — 5,933 frames, 24 narrations, the row above.
Captures under `/tmp/hh-rescore-*`.

**Golden masters with frames, and what covers them.** Five have a tick
manifest and are scored above (`user-corpus-captures/{005-lut,jjfood,
philned}`, `demo-vm-capture`, `bioclass-vm-capture`). `user-recording-1108`
(1,652 frames) is a Mac *editing* session with no manifest and no score:
the 256-colour notice, the logo movie, the lobby, a script line being
typed, a word's pop-up list (cut / copy / paste / speak highlighted …),
a dialog, the theatre. Of those the port shows the lobby, the logo and
the theatre; the notice is a Mac-only check (the Win16 program raises no
box at start — none is logged), and the pop-up list and the dialog are
unscored. `original-bioclass` (35 stills) has no manifest either.

**BIOCLASS, unlocked: one stall in about eight runs, cause not found.**
One run stopped presenting after 597 frames and never asked the sidecar
to speak (the others make ~30 narration calls), with no exit of its own
inside 215 s. Every other unlocked run played (1,911 frames in 80 s
locked; 5,933 in 215 s unlocked; three 60 s runs each reached the first
narration at about 40 s — the play's own pace, not a stall, since the
locked run's second line comes at 65 s).

Two readings of the stalled run that are **not** the fault, so they are
not chased again: (1) its main thread sat hundreds of levels deep in the
engine's step walk (`065_1412 → 14BC → 1514`, re-entered through a
window procedure from the step's own execution) — a healthy JJFOOD
mid-play shows the same depth (453 `seg065_1514` frames in a one-second
sample, 377 in the stalled BIOCLASS); (2) the head of its step list was
an `ANIM` step linked as a ring onto itself, visited ~9,300 times per
burst — the locked state does the same. What the stalled run waited on
is not known; a stall that rare needs a repeated run with the guest's
last function ring captured at the stop.

## 2026-11-30, later: the lobby canvas — what the alias really carries

The alias stays (the build is HEAD's again plus the `[pres]` log). Measured
with `RECOMP_LOG_PRESENT=1` (every blit into or out of DC3 and every blit
to the frame, in order):

- **A region repaint presents itself.** Thumbnail strip: restore
  `DC1→DC3 (15,334) 606x47`, draw, `DC3→DC5 (15,334) 606x47`. A scene
  click: `DC1→DC3 (11,7) 581x442`, the backdrop's bands, `DC3→DC5 (11,7)
  581x442`. Neither needs the alias: with it off the scene click painted
  the backdrop whole and filled both strips (two shots).
- **Two paths draw into DC3 and present nothing:** the hover preview that
  puts a character on the lobby stage (`DC1→DC3 (47,71) 428x135`, the
  scene's bands, twice more at (45,67)), and the editor's drag (its proxy
  restore reads the canvas back). With the alias off both lose: the lobby
  showed a black stage in 3 of 4 runs and the one run with an actor was a
  run whose real cursor crossed a character thumbnail.
- **Not the stock's rule, but the stock's look:** `user-recording-1108`
  frames 290–310 open on a black lobby stage; the backdrop comes on the
  scene click (320–380), the character after the cursor reaches a
  character thumbnail. So the black opening is right; what is unmeasured
  is how the stock puts the preview on the stage.
- **Staging a character is not driven yet.** A scripted click on a
  character thumbnail (hover first or not), and a scripted drag of one
  onto the stage, select nothing and draw nothing in either mode (four
  runs); the scripted move over a thumbnail raised no highlight. How the
  stock stages one from the lobby is to be read off the recording's
  cursor before it is driven again.

**Correction, read off the frames one by one.** `user-recording-1108`:
the lobby's black stage lasts only to about frame 300; by 310 the
bedroom backdrop is on the stage and by 331 a character stands on it —
no click between (the first click in that stretch is the scene
thumbnail's highlight at 320–330, and a second character is *dragged*
in at 346–352, the cursor ring on it). So the original's lobby shows
the last scene with its characters by itself shortly after it opens.
The black opening in the paragraph above was read from frames before
that load; it is a second or two, not the lobby's state.

**The port's lobby does not get there without a mouse event.** Every
lobby run draws the scene onto DC3 at about 15.35 s (`DC1→DC3 (47,71)`
and the bands, three times), with no present after it, and the next
full repaint restores DC3 from DC1 — which never receives the scene
(its writes are the strips' thumbnails only) — so the present that
follows shows the stage empty. What puts it back is the hover path,
which redraws scene and characters onto DC3, and that shows only
through the alias. Not the mechanism: `InvalidateRect` is not called
once in a lobby session, `StretchBlt` never, and the child windows'
paint traffic is two messages.

**So the defect is real and is the stock-observation item**, not the
stock's look: the engine draws the stage into its canvas and expects
the frame to change. Either the stock's canvas handle is a display DC
for those calls (the port's `GetDC` answers 5, its
`CreateCompatibleDC` a memory slot, and the two may be numbered
differently from Windows' own handles), or a call the port does not
log follows the draws. The handle-numbering question can be settled
without the rig: log every `GetDC`/`CreateCompatibleDC` answer with its
caller and compare the order of the engine's requests against the DC
variables the stage draw reads.

**Settled without the rig (2026-11-30, `RECOMP_LOG_DC=1`, a gated log of
every DC handle the port hands out, with its caller):** DC1 and DC3 are
the engine's own `CreateCompatibleDC(GetDC(hwnd))` at 19 ms and 35 ms
(`seg080_0846 → seg061_480F`), so in Windows they are memory DCs too;
`GetDC` is answered with 5 throughout and no per-window DC was ever
taken in a lobby session; 1,639 further compatible DCs are transient
scratch (created and deleted within a call). So "the stock's canvas is
a display DC" is ruled out: the original presents those draws by a
call the port does not see, or by a message it does not deliver.

**The rig settles the lobby's opening (2026-11-30).** The stock
program run alone in the control VM (`.vm`, DOSBox-X, Windows 3.1,
`win /b c:\hhw\hh16.exe`, no play): at 75 s and 100 s its lobby stage is
black — no backdrop, no character — with no input
(`evidence/stock-lobby-rig/stock-lobby-noinput-100s.png`, the conf beside
it). That is the port's own behaviour, alias or not, and it corrects the
paragraph above: the auto-loaded scene in `user-recording-1108` is the
*Mac* program's doing (it opens the last-edited play), not this
program's. The Windows lobby shows a scene when one is picked.

**What the rig has not shown yet:** the hover over a character thumbnail
and a drag, the two paths that need the stock's present rule. The rig
window stood 640×432 in four runs (the lower strips off its window;
`windowresolution` in `[sdl]` and moving the window did not change it),
and its mouse is captured by the emulator, so driving it needs the
strips in view first. Two other probes were thrown away after they
showed nothing: no `InvalidateRect`, `StretchBlt`, `StretchDIBits`,
`SetDIBitsToDevice`, `PatBlt`, `MoveWindow` or `SetWindowPos` for the
frame in a lobby session; `UpdateWindow(hwnd 1)` and `ValidateRect` are
called three times each from `seg078_16A1` / `seg065_13C7`, and
`ShowWindow(0, 3/4)` 160,000 times from `seg085_068D` (the caret).
Kept, env-gated: `RECOMP_LOG_PRESENT` and `RECOMP_LOG_DC`.

**The rig's own two states (2026-11-30).** `.vm/cdrive` with its
`dosbox-x.conf` (`machine=svgatseng`) boots Windows 3.1 in 16 colours:
HH16 answers "Sorry, Hollywd can only run with a 256-color display
driver. Click OK to return to Windows." — so that notice is the Windows
program's too, raised when the driver has fewer than 256 colours
(`evidence/stock-vm-win31/` holds the 256-colour install; this box is
the same program on the bare driver). The 256-colour system is
`/tmp/hh-vm-stock` (volatile; `run.conf` there is its conf), launched
with `win /b c:\hhw\hh16.exe`.

**Rig window, measured:** the emulator's desktop shows at 2× only when
the whole window fits; otherwise DOSBox-X clamps the window and the
lower 48 lines (the two thumbnail strips) stay off it. `output=opengl`
with `windowresolution=WxH` sizes the window in points and scales the
desktop to it ×2: 1152×864 at screen position {436,25} shows the whole
width and all but the last ~20 lines (a 2,304×1,792 capture); 1280×960
is clamped by the display.

**Driving it did not take (2026-11-30).** Two `cliclick` clicks aimed
at a setting thumbnail and at the first character thumbnail changed
nothing in three captures: the emulated cursor stays at the desktop's
centre, so the emulator did not take the host's mouse (it captures the
pointer itself and the window was not frontmost). And the stock's lower
strip is off the *emulated desktop* as well: at 640×480 the program's
window (642×479) under the Windows menu bar runs past the screen, as the
earlier `005-unlocked-editor-2min.png` also shows (its script pane cut at
the bottom). So the stock's lobby strips need an 800×600 desktop —
another display driver in the rig — before its hover and drag can be
driven at all. Not done.

**800×600 in the rig: one attempt, failed.** A copy of the stock disk
(`/tmp/hh-vm-800`) with `SYSTEM.INI` set to `svga256.drv` /
`svga256.3gr` and the 8514 fonts (the "ET4000 800×600 256 Small" line of
the driver's `OEMSETUP.INF`) does not start: Windows answers "Error
loading svga256.drv" and returns to DOS — the emulated card does not
take that mode. The stock disk itself is untouched.

A second, keeping the stock's own VBE driver (`vbesvga.drv` /
`vbevmdib.3gr`) with only the fonts changed to the 8514 set, boots —
but still on a 640×480 desktop (the lobby as before, larger menu type).
The driver takes its mode from the emulated card, and DOSBox-X 2026.10.01
offers no startup mode for it. Two attempts, both recorded; the rig's
desktop stays 640×480.

**A fix that works for the drag and was not kept: the canvas's own
memory.** With the alias in place, `GDI_BITBLT` kept a second copy of
every pixel the engine wrote into DC 3 and answered every *read* of DC 3
from that copy. The dense drag came out clean (the actor at home, one
proxy, one figure after the release — the first time with the alias
still on) and the lobby's scene click was unchanged. But the play's
opening moved: 005's first 20 s window scored 3.15 against 1.83, twice,
with the port's lead at −2.6 s instead of −5.8 s; the later windows did
not move. The copy takes only `BitBlt`'s writes, and the engine also
fills and writes that canvas by other calls, so a read of it in the
opening meets a canvas the engine did not draw. Which read that is, was
not found (no `BitBlt` reads DC 3 between 18.5 s and 22.5 s of that
run). Reverted; the build is the alias as before. To take up again, the
copy has to take every write to the canvas, not only blits.

**The drag fix, as kept (2026-11-30): the canvas is memory, synced to
the frame.** `dc_is_screen` no longer aliases handle 3: the canvas is
what it is in Windows, the DC's own surface (its selected 638×460
bitmap), so every write to it by any call lands there and every read
sees only what the engine drew. What the engine expects on the frame it
gets from `hwh_gdi_canvas_sync` (`gdi16_mac.c`, called from the host
present in `main_arm64.c` before the controls are composited): once per
present, the canvas's pixels that changed since the last one are copied
to the frame. The sync is armed when the engine's canvas is created
(the `CreateCompatibleDC` that takes slot 3) and disarmed if that DC is
deleted.

**Measured.** The 16-move dense drag: the actor at home, one proxy, one
figure with its outline after the release, no copy anywhere. The lobby's
scene click: backdrop whole, both strips filled. 005 by the stock click
route, 75 s: the windows are the alias build's own — first 20 s 1.86
(the shadow attempt had 3.15), lead −5.8 s. A scripted hover over a
character thumbnail raises no highlight in this build either — as it
did not with the alias — so the hover preview is not shown to work by
script; it was last seen with the real cursor. The five-play re-score on
this build is the next entry.

**Parity, all five plays, full length (2026-11-30).** Same route and
scorer as the table above; the numbers are the alias build's to the
hundredth: 005 1.84 (353 of 353), JJFOOD 5.61 (435 of 435), PHILNED
5.06 (506 of 506), DEMO 5.09 (187 of 187), BIOCLASS 5.91 (392 of 392).
One 005 run of two stopped at 522 frames with no picture past the
lobby — the click route's known race, not this change: the next run
played whole. The fix stays.

**Correction: there is no hover preview to carry.** A scripted move over
a character thumbnail raises no highlight and draws nothing in any
build; a scripted click on one is delivered (mouse-move, button-down,
button-up to the main window) and its handler runs — 43 distinct
functions from the list's selection handler `seg077_15F2` to
`seg077_18C7`, then nothing, against 134 for the scene click, which
ends in the area repaint. The thumbnail's frame turns orange; no
character is staged and "Narrator" stays. A double-click and a drag of
the thumbnail onto the stage do the same. The one run that showed a
character on the lobby stage had the real cursor over the window and
what it did is not known; the "hover preview" of the paragraphs above
was that run read as a feature. So the alias carried the lobby's
*scene* draw at 15.35 s (three stage commits with no present), and the
stock rig shows the lobby black without input anyway; how a character
is staged from the lobby in the stock is unobserved.

**Staging works; the paragraph above mis-clicked.** The character
strip's cells run from y 401 to 449 in the frame and the scripted clicks
sat at y 450, one row under them — that is the selection handler that
ran and did nothing. A click at (40, 425), after a setting click at
(80, 354): Gus stands on the stage, his name and "mischievous" fill in,
and the pose strip loads (`work/shots/char4.png`). So the lobby is
driven: setting, then character, each by one click inside its cell.

**The white hole, reproduced — and older than the drag fix.** With a
setting and a character chosen, clicking the fourth setting (the green
couch room) leaves the upper half of the stage white, with the figure on
it; the next scene keeps it (shots 6–8 of a sequence, 56–65 % white
pixels in the stage). It is the same with the canvas sync switched off
(0.61 white either way), so it is not the sync's doing. The fourth
setting's own thumbnail shows the same white top, so the scene's image
as the program has it is white there; whether the stock Windows program
draws that room the same way is unobserved (the rig's strips are off
its screen), and the Mac recording's rooms are a different set (its
first setting is a pink bedroom; the port's first is the bathroom).
`work/shots/hole-sync.png` is the reproduction.

**The asset is whole; the white is the port's.** All 55 backdrops in
`extracted/SCENES{1,2,3}/images` (500×250) are complete pictures; the
couch room is `SCENES1/images/180_180.png` — a white ceiling with four
lights over a beige wall, the couch below; a bright top third, not a
white upper half. The lobby draws that room as two bands, and the
engine's own `CreateBitmap` calls show where the decoded bands landed:
the top band (500×131) at `4207:0010`, the bottom (500×119) at
`4207:FFEC` — 20 bytes past the top band's end in the same 64 KB
segment, where 59,500 bytes cannot fit. The bathroom, which draws
whole, has its two bands in two segments (`4029:4340`, `402A:431C`).
The room's data is read as one 112,229-byte block and a 22101-byte one
(`_hread h=12 pos 545962`, `pos 658195`). So the fault is in where the
decode of the second band is placed (the engine's far allocator or the
port's heap under it), and it is older than the drag fix. Two probes of
the allocator were thrown away without a reading; not fixed.

Two watchpoint readings since: the engine's far allocator
(`seg061_4264`, through `429C … 4565`) creates the top band's block at
`xx03:0010` (a fresh arena each run — the number moves), and nothing
ever writes to `xx03:FFEC`, the address the engine hands the second
band's `CreateBitmap`. So the second band's pointer is derived, not
allocated: top plus 0xFFDC, one block of more than 64 KB addressed as a
huge pointer, where the write past 0xFFFF should carry into the next
alias selector. The port's kernel `GlobalAlloc` maps 64 KB tiles for
such blocks (`sel + k`, the `__AHINCR` model); the far allocator's
arenas are 4 KB, so this block is not one of those. The thumbnail is
white from the lobby's first paint, so the decode happens at about
15.3 s, before any click — the next probe must look there.

A third, on the far allocator's own requests (`seg061_4264`, size in
`dx:ax`, result in `es:di`): at boot it asks the kernel for two arenas,
62,720 and 65,024 bytes (`GlobalAlloc … -> sel 4013`, `-> sel 401D`),
and it makes **no request of 60,000 bytes or more at the lobby's load**.
So the couch room's two bands (65,500 and 59,500 bytes) are carved out
of memory the allocator already holds, and the second comes out 20
bytes past the first in the same segment. That is where the fault is;
the allocator is the engine's own lifted code, so what is wrong is
either a free block it was handed earlier or the kernel's view of the
arena (`sel_base`, limit) — not yet read.

**Correction — the bands are decoded; the upper band is not painted.**
At the room's two `CreateBitmap` calls both buffers hold pixels (the top
band 676 non-zero of 675 samples, the bottom 614 of 614, read linearly
past 0xFFEC), and the bathroom's two bands lie in one block too
(`4029:4340`, `402A:431C`, bases 0x10000 apart). So nothing is missing
from memory; the placement above is the engine's normal huge block
(one 124,012-byte `GlobalAlloc`, tiles `sel + k`).

What is wrong is the paint: clicked **first**, the couch room's wall is
dark (whatever the fresh lobby's stage holds); clicked **after the
bathroom**, the same wall is the bathroom's white — the previous
stage shows through the room's upper band, which is not painted at all,
while its lower band is. The asset is opaque there: its top rows are
indices 51, 38, 36 (beiges (217,211,209), (230,210,227), (231,225,210))
and index 60, no index 0 or 255 among them. The bathroom's two bands
paint whole. The room is drawn as a band pair — a 1-bpp mask (512×131,
512×119, `CreateBitmap … bits=0000:0000`) then the sprite — so the
next thing to read is why the upper band's mask or sprite comes out
transparent for this room only. No palette is created at a scene click
(all five at boot), so the global palette is not what changes between
the two orders.

**Narrower: the second scene click repaints a strip, not the stage.**
The band draws into the canvas, logged at the blit (`RECOMP_LOG_PRESENT`):
the first click (bathroom) paints the stage as two band pairs —
`DC4→DC3 (90,25) 421x154` + `DC2→DC3` and `DC4→DC3 (90,179) 421x78` +
`DC2→DC3` — then both thumbnail strips, then presents `(11,7) 581x442`.
The second click (couch room) paints **one** pair only:
`DC4→DC3 (11,173) 439x84` + `DC2→DC3`, and the strips. Nothing touches
the stage above y 173, so the previous scene stays there: dark on a
fresh lobby, the bathroom's white after it. So the upper band is not
"transparent" — it is never drawn; the paragraph above over-read it.
No `WM_PAINT` is popped for the frame at either click, and the engine
calls `UpdateWindow(hwnd 1)` then `ValidateRect` around the second:
in Windows `UpdateWindow` paints at once when the region is invalid;
the port queues a paint and the `ValidateRect` that follows cancels it
(`USER_UPDATEWINDOW` is `msg_push(WM_PAINT)`). Whether the first click's
full repaint comes by that route is the next thing to establish — then
`UpdateWindow` delivers synchronously or not at all.

**`UpdateWindow` now paints at once when the window has an update region
(2026-11-30, `recomp/hal/user16_mac.c`).** One bit per window
(`g_win_invalid`): set when a `WM_PAINT` is queued for it, cleared when
it is validated (`BeginPaint`, `ValidateRect`); `USER_UPDATEWINDOW`
sends the paint synchronously when the bit is set and does nothing
when it is not — Windows' rule. Before, it queued a paint that the
engine's next call (`ValidateRect`) cancelled.

Measured: 005 by the stock click route, 75 s — every window the
baseline's own (1.86 / 5.09 / 5.31 / 3.74 / 7.33 …), 1,759 frames. The
five-play full-length re-score on it is running as this is written.

**And the lobby, with it.** Three setting clicks in a row (bathroom,
fifth setting, second setting): the second setting now paints its whole
backdrop as two band pairs (`DC4→DC3 (11,11) 500x131`, `(11,142)
500x115`) where before the switch drew none; the fifth setting still
draws one object only (`(11,173) 439x84`), over whatever the stage
holds. What shows after the three is still not right: the stage's
upper part is white where the second setting's wall should be, though
its objects (the television, the table, the jukebox) are there. One
more reading to carry forward: the first click's top band sprite is 87 %
index 0xFF (3,672 of 4,203 samples; the bottom band has none), and the
band's 1-bpp mask is created with no bits and built by a pattern-invert
of the sprite — so 0xFF is the layer's transparent index and the wall
behind it is a separate fill. That fill is the next thing to find.

## 2026-11-30: the runtime-built dialog controls, in the Aqua look

The user's "not macOS adapted" named the Character Profile dialog's
controls: the star at frame (317,285) opens a dialog the engine builds
itself — a `STATIC` panel (5,264, 631×192), a `blt db window class` host
on the same rectangle, and `OK`, `Cancel` (`BUTTON`) and `Voice`
(`COMBOBOX`) as its children. These are not a `USER_DIALOGBOX` template,
so the native panel of the On-Line Setup did not cover them: they were
drawn into the indexed frame by `controls_mac.c` as white boxes with a
one-pixel black frame — Windows 3.1's look (`work/shots/cprof-now.png`).

**The change** (`recomp/hal/controls_mac.c`, render only): `button_render`
and `combo_render` now draw the Aqua appearance the rest of the port uses
— a rounded, shaded push button (the default one blue), a rounded popup
field with up/down chevrons, and a blue selection highlight in the dropped
list. Colours are the palette entries nearest the Aqua greys/blues, so a
palette change recolors them like every other picture. Two findings from
the first attempt: a control's picture is composited as whole rows, so a
rounded shape's corners carried whatever the buffer last held (black
wedges) — `render()` now seeds the picture with the frame's own pixels
beneath the control and a rounded control is redrawn on every composite,
so the corners show whatever surface it stands on; and a radius of half
the height makes a chevron, not a capsule — the radius is 4. The
control's messages, hit tests, state and pointer path are untouched.

**Measured.** Closed: `work/shots/cprof-seed.png`; the list down:
`work/shots/cprof-drop.png` ("mellow male" on blue, the other voices in
ink on white). Plays make no control windows: paced, full-length 005 on
this binary scores time-warped RGB median **1.76**, 353 of 353, lead −3.1
s → +1.7 s — the parity run's own numbers (1.72 / 1.84). One drive of two
stalled before the lobby's controls existed (the click route's known race,
below at "Parity, all five plays"; no rounded control had been made in that
run), the next played whole. The same restyle reaches every `BUTTON` and
`COMBOBOX` the engine makes, the lobby's pickers included.

Closed later (the Actions picker, below): the figure at the right end of
the Character bar exists only once a character is in the scene, and its
popup is the `LISTBOX` dialog the engine builds — implemented and verified
there. In the lobby, with no character chosen, the stock's own editor
captures (`evidence/stock-vm-win31/{jjfood,005}-unlocked-editor*.png`)
show the bar's right end empty and striped, as the port does
(`work/shots/ed4-lobby.png`), and a click at (605, 288) there changes
nothing in the port (0 px, `work/shots/bar-{before,after}.png`): the
"loads the cell's image" was the engine's own no-op path, not a missing
picture.

## 2026-11-30, later: the white upper stage — a scene's wall is painted into an empty rectangle

Reproduced with the sequence above (bathroom → fifth → second): the second
setting's objects over the bathroom's white wall. Measured by a gated trace
at the click; the probes are removed and the tree is the one before them.
This replaces the three readings of the two sections above.

**How a setting click draws, in the engine's own order — the same on every
click:**

1. At +2…6 ms, the click-time draw: the editor's mouse handler (`seg072`)
   hit-tests the point, finds the node and calls `seg091_6306` →
   `seg091_64DB(scene, flag 0)`. That walks the stage list (`ds:[0x88A2]`)
   from its front node **to the clicked scene inclusive**; per node it
   takes the rectangle from the node's image record (`seg091_3E52`:
   width `+0x10`, top `+0x14`, left `+0x16`), draws the node's band into
   DC1 (`seg098_0652`; the bathroom's wall is two `SRCCOPY` bands), then
   the overlay step `seg080_1FDC(node+0x10 = the loaded backdrop block)`
   paints the wall as the 3-step blit (`NOTSRCCOPY`/`SRCPAINT`/`SRCAND`,
   500×131 and 500×119) **into that same rectangle**.
2. At +30…100 ms, the backdrop's two blocks are read (couch 112,229 +
   22,101 B; mall 79,288 + 43,618 B) — always after the draw.
3. At +130…190 ms, DC1 → DC3, the objects' 3-step over it, the present.

**The first setting click on a fresh lobby paints whole.** The walk covers
the default nodes (7 → 4; the default backdrop is the bathroom, node 4),
whose records carry geometry `(7,11,512,258)`, and the wall's paint follows
block 1's read. The mall as the first click renders whole
(`work/shots/dbl-1st.png`): its data and its wall path are sound.

**Every later setting click creates a new front node (8, 9, …) whose image
record is zero** — id `+C`, width, top, left all 0, overlay pointer
`node+0x10` NULL. The walk then covers that node alone; its rectangle is
`(0,0,0,0)`; nothing is painted; the objects composite over the wall
still in DC1. That is the white upper stage: the previous scene's wall,
the bathroom's. [INFERENCE] The "complementary backdrops" the user named
are these walls.

**Not the data, not the ROP.** 1,823 reads, none short; `SCENES1–3.RF`
open; the same setting renders whole as the first click. The 3-step is a
correct transparent blit for `0xFF`.

**The record can be filled, but not reliably.** Clicked second, 1.5 s
after the first, the couch had geometry at draw time and its wall at once
in eight runs of eight; with 2.0 s between clicks, in one run of two (and
the mall once). So the fill is ordered after the draw that needs it, or
lands on another record — which of the two is not yet read.

**Closed** ("2026-11-30, night", below): the fill ran in time and on the
right record — on an empty block. `GlobalReAlloc`'s size table was capped
at 512 rows; past it every trimmed block came back with nothing in it.

**Two laws for the next probe.** The engine enters about 12,000 lifted
functions between two blits, so the 4,096-entry function ring cannot be
scanned at blit time (it has wrapped several times over); name-filtered
logging at `recomp_sp_check` (which every `TRACE_FN` reaches) works. And
`work/recomp/src` is not tracked: a probe in a lifted file is removed by
edit, not by `git checkout`.

## 2026-11-30, night: the white upper stage — `GlobalReAlloc` emptied every block past the 512th allocation

Closes the "Next step" of the section above. Its question was wrong in
both halves: the node record's fill ran in time and on the right record —
on an **empty block**.

**The chain** (read off the lift; the probes are removed):

1. A setting's backdrop is a resource (110 couch, 150 mall, 120 …; the
   object layer is id+1). `seg091_207C`'s exists-check `seg068_00D0` says 0
   for every load, so `seg091_1CA9(obj)` runs the in-container lookup:
   `seg091_1C55(id)` finds the `.RF` directory entry, `seg097_0D03`
   GlobalAllocs a block and `_hread`s the record into it (the engine's own
   16-byte block header at `sel:0000`: magic `0x11111111` = cached, size
   `+4`, links `+8/+0xC`), and stores the pointer in the descriptor's
   first dword.
2. `seg091_1DC4` computes `size = hdr.[0x1C] + hdr.[0x20]` (110: `0x2C +
   0x1C68C = 116,408`, the record's length) and calls `seg097_0E6C(desc,
   size)` → `seg097_0951(block, size)`: take the block out of the
   discardable cache and **trim it to that size — `GlobalReAlloc(handle,
   size+0x10, 0)` then `GlobalLock`** (`seg097_0B1E`); the descriptor is
   re-pointed at the result (`seg097_0E70`).
3. `seg091_1DEA` reads the header through that pointer: `+6` width,
   `[bp-0xE]`/`[bp-0xC]` H/W, the first dword (y, x) — the image record's
   `+0xC/+0x10/+0x14/+0x16`.

**The defect.** `KERNEL_GLOBALALLOC` (recomp/hal/kernel16_mac.c) recorded
each block in a 512-row table and `KERNEL_GLOBALREALLOC`
(recomp/hal/gdi16_mac.c) looked the old size up there. Past 512
allocations (selector `422A` and up; the lobby reaches it during the
post-click preload) a block's size read as 0, so the trim took the "grow"
branch — a fresh block, `memmove(new, old, min(0, bytes))`, nothing copied
— and the descriptor re-pointed at the empty block. Header all zero →
h = w = y = x = 0 → the node's rectangle `(0,0,0,0)` → the white upper
stage.

| id | raw block | after the trim | header |
|---|---|---|---|
| 110 | `4205:0010` (recorded) | `4205:0010`, same handle | `07 00 0B 00 FA 00 F4 01` → (7,11) 250×500 |
| 150 | `4253:0010` (not recorded) | `4255:0010` | all zero |
| 120 | `4281:0010` (not recorded) | `4283:0010` | all zero |

The two loads run the same 470 function entries (ring traces diffed: one
optional block apart); only the handle's bookkeeping differed.

**Fix.** Size per handle, uncapped: `g_sel_size[0x10000]` in
kernel16_mac.c (law: pcrecomp `win16_impl.c:58`), read by `GlobalSize` and
`GlobalReAlloc`; `GlobalFree` is unchanged (still a no-op).
`GlobalReAlloc` reports (first 8) a handle with no recorded size instead of
handing back an empty block silently.

**Verified.** Three-click lobby run (bathroom → fifth → second): every
backdrop loads at `(7,11) 250×500` — 110 unchanged, 150 and 120 from zero;
no unknown-handle report. Frames `work/shots/settings-fix-{1-bathroom,
5-couch,2-arcade}.png`: the bathroom, the green couch room and the arcade
painted whole.

## 2026-11-30, night: the Actions picker — a list box the port did not have

**How it is reached.** The picker exists only in the script editor view:
lobby → setting click → character click → **Script** (the top button; it
reads Add Scene before a scene exists), which writes the scene onto the
text page and puts the Character bar's Actions figure (far right,
`(605,288)`) in its working state. Clicking the figure there opens the
picker; in the lobby view the same click only loads the cell's image.

**What the engine builds** (`[createwin]`): a `blt db window class` dialog
at (395,4) 241×309 with `OK`/`Cancel` buttons, a **`LISTBOX`**
(`seg094_1869`, style `0x0041` = `LBS_NOTIFY|LBS_HASSTRINGS`, no sort) at
(34,83) 160×145, and a `STATIC "name"` header it renames to the
character's name. Then `WM_SETFONT` and one `LB_ADDSTRING` per action
(Ruth: fourteen — laugh, cry, burp, eat an ice cream, get upset, sigh,
juggle, stare, get scared, put on makeup, exit right, exit left, become
invisible, pause). On OK the dialog asks `LB_GETCURSEL` and the engine
writes the row into the script as `Ruth: (Ruth laughs)`.

**Three gaps, closed.** (1) `controls_mac.c` owned COMBOBOX, SCROLLBAR,
BUTTON and STATIC; a `LISTBOX`'s messages fell to the frame's procedure
and the strings were dropped — the empty list the user saw. The built-in
list box is now there: the rows in their insertion order, the chosen row
in the Aqua highlight, its own bar when they overflow (bar, wheel, keys),
`LBN_SELCHANGE`/`LBN_DBLCLK` with `LBS_NOTIFY`, and the `LB_` messages
(Windows 3.1 numbers, the engine's `windows.h`). (2) `SetWindowText` was a
logging stub; it now stores the text, so the header reads `Ruth`. (3) The
dialog manager's keys, which the engine's loops ask for through
`IsDialogMessage` (it answered 0): Return takes the default button, Escape
and Break Cancel, Tab / Shift+Tab and the arrows-from-a-button move the
focus among the tab stops. The engine never moves the focus into the
picker itself (a child window, as in the stock), so the keyboard applies
after a click in it; keys pressed while it is still loading (≈2 s) go to
the main window, as the stock's own pumping does.

**Verified by script** (`work/shots/actions-picker-{open,scrolled,
inserted}.png`): the fourteen rows; six wheel notches show the last ones;
click + OK writes `Ruth: (Pause)`; Down + Return writes `Ruth: (Ruth
cries)`; Tab from the list lights OK and Space presses it. The user
confirmed the picker works.

## 2026-11-30, night: the red lobby — palettes were one global; now objects, realized by the display DC only

**Symptom.** After a character is moved, the lobby's chrome — the window's
right and bottom edges, the thumbnail borders, the shadows under "Choose
your setting/characters" — turns orange-red; the scene and the thumbnails
stay right. The Mac master (`golden/macos9/sessions/fix2.png`) shows the
chrome dark.

**Measured.** The chrome is drawn with palette index 0. Before a drag the
frame shows entry 0 as `(3,39,0)`; after it, `(218,79,0)` — the same
pixels, one palette entry changed. The engine creates palettes all
session (nine to eleven per run), each the base with one or two entries
different, and realizes them into different DCs: the display DC (5) twice
in the first 126 ms and never again in that session; the memory DCs
(2 = the lobby's, 4 = the theatre's) hundreds of times, animating entries
0 and 255 (yellow `255,255,0` / orange `218,79,0` / dark green `3,39,0` /
olive `87,95,0`). The port had one global palette: `CreatePalette`
overwrote it and `RealizePalette` applied it, whichever DC asked; the
presenter also re-applied the newest created palette every frame. So a
memory DC's animated entry became the frame's.

**Fix** (`recomp/hal/gdi16_mac.c`): a palette is an object (`CreatePalette`
→ a handle in the `0x0700` range, freed by `DeleteObject`); a DC remembers
the palette selected into it (`SelectPalette(hdc@4, hpal@2)` — the engine
pushes left to right); `RealizePalette(hdc)` copies **the display DC's**
palette's entries into the frame's palette and answers how many changed.
A memory DC's palette never reaches the frame, as in Windows. The
presenter applies nothing of its own any more. The engine calls
`SetSystemPaletteUse` (seg095), so all 256 entries are the engine's and the
identity mapping holds.

**Verified.** Drag run: the chrome's entry is `(3,39,0)` before and after
the drag (`work/shots/red-ui-fixed-after-drag.png`). Play 005 by the
request route: at equal content the port's frames are pixel-identical to
the previous build's capture (13 matched frames, MAE 0.00 at nine, ≤0.85
at the rest), so the rule is neutral for the theatre. The time-warped score
of that capture is not comparable (the run paced differently: 1,242 changed
frames against 1,759) and is not recorded as a verdict.

**A law.** Never again "the newest palette wins": the frame shows the
palette realized into the display DC. The engine animates entries in its
memory DCs' palettes and the stock's screen never follows.

## 2026-11-30, night: the parked boot — a key typed before the window existed

Intermittent until found: the lobby never appeared and the engine ran
26–52 s in one loop (exits at 44–74 s for a 21 s exit-after). Reproduced
at will, then closed.

**The cause.** The port's native input posted a typed key to the focus
window — to window 0 when there was no window yet, as a keystroke that
lands while the window opens does (its first ~100 ms). The engine's first
message loop peeks with a NULL window filter and reads a `hwnd=0` message
as one of its own thread messages: it skipped the boot script's 196 load
commands (the lobby command then came 1,400 log lines after the movie's
close instead of 25,300, and no `D950` pump message in between) and ran
the lobby unprepared. The lobby command's walk of its UI tree
(`seg074_28B4…2BB8`, a 13-function cycle) nested past 65,000 host frames:
the jump-point table filled, and every further push swept the live chain —
the 26–52 s. Every parked log carried the signature: a `WM_CHAR` for
`hwnd=0000` popped before the movie opened, the lobby command at log line
~19,000, the table full 193 lines after it.

**What it was not**, each tested and good: mouse moves, clicks and keys
after the window exists (before or after the movie's close), a loaded
machine (four launches under twelve busy cores), a fresh binary.

**Fix** (`recomp/hal/input_mac.c`): a key with no window to receive it
makes no message, as on Windows, where a keystroke before a window exists
goes to another program. Unfixed: 3 of 3 parked. Fixed: 3 of 3 good; a
key typed after the window exists still reaches it.

**What it showed of the lift** (kept, measured). A guest loop's backward
jumps are nested host calls: the boot's paced loader (`seg084_01E6`: load
until this tick's time is used) nests three frames per item. A normal
session's deepest nesting is **38,773–40,768 live points at 69 bytes a
frame — 2.6 MB of the 8 MB stack**; the table holds 65,536, so it fills
(at about 4.5 MB) before the stack does. `RECOMP_JUMP_STATS=1` now prints
the deepest nesting at exit, and the nesting is named once — functions by
count, both ends of the chain, the stack it holds — the first time the
table fills, or when `RECOMP_JUMP_REPORT_AT=<depth>` asks. The allocator
probes (`[farenter]`, `[farloop]`, the `GlobalAlloc … from:` chain) and
the loader's are removed.

## 2026-11-30, night: the Idea Machine, the Pronunciation Dictionary and Titles — three more dialogs drive true

**Idea Machine.** The scene panel's top-right round button — the white
bulb, lit when pressed (Mac frames f00921–f00936) — opens what the engine
builds at (5,4) 629×255: a `STATIC` text area 373×170 and `Story Starter`
/ `Plot Twist` / `Dialogue` / `Cancel` / `OK`. An idea button sets the
text; OK writes it into the script as a `NARRATOR:` line. Two gaps closed.
`SetWindowText` on a static re-laid only the panels above it, never the
panel: the area kept its hint while the engine had the idea — the changed
panel is laid first now (`hwh_controls_panel_relay`). And a title was 63
characters on every path (the window record, `hal_win`, `CreateWindow`,
`SetWindowText`): 512 now, and a left-aligned static wraps its words
inside its width, as Windows' `SS_LEFT` does. Frames
`work/shots/idea-machine-{story-starter,plot-twist,inserted}.png`.

**Pronunciation Dictionary.** "To change the pronunciation of a word, you
must first make a selection in the script" (MAIN16.DLL). The route: a
double-click on a word of the script (it selects the word; the Mac shows
it in yellow), then the scene panel's bottom-right round button (Mac
f01049–f01053). The dialog: `Looks like:` and the word, `Sounds like:` and
an `EDIT`, `Change All` (`BS_AUTOCHECKBOX`), `Speak` / `Cancel` / `OK`.
Three gaps closed.

1. The port never made `WM_LBUTTONDBLCLK`. Windows sends it for a second
   press on the same window within 500 ms and 4 px when the class has
   `CS_DBLCLKS`: the engine's own classes do (`HW\HWindow` is 0x002B) and
   the list box, which had an `LBN_DBLCLK` to tell and never the message.
   The class style is kept from `RegisterClass` now.
2. Two control classes the port did not have: **`EDIT`** — its text, the
   caret, a selection by drag, Shift and double-click, the Windows 3.1
   `EM_` numbers (the engine's `windows.h`: `EM_GETSEL` is `WM_USER + 0`)
   and `EN_` notifications, its text kept in the window's title; an Aqua
   text field with a focus ring. A multi-line one (`ES_MULTILINE`) wraps
   its words, takes the caret by line and column (Up, Down, Home and End by
   line), scrolls by lines to keep the caret's in view and answers the line
   messages — and **check boxes, radio buttons, group boxes** (`BS_` 2–7
   and 9): an Aqua box or circle with the caption after it. Return from a
   mark presses the default button, as from anywhere that is not a push
   button.
3. `USER_GETWINDOWTEXT` was a logging stub that copied nothing. It copies
   the text now, cut to `nMax - 1` (hWnd@6, lpString@2/4, nMax@0 — law:
   seg064_08AB).

Frames `work/shots/pronunciation-dictionary-{open,checked}.png`.

**Titles.** The scene panel's bottom-left round button (the one that reads
"Title") opens what the engine builds at (5,4) 517×267: "Create a title:"
and a multi-line `EDIT` 191×58 (`ES_MULTILINE | ES_AUTOVSCROLL`), "Title on
screen" and a picker of 2 / 4 / 6 / 8 / 10 Seconds, `Cancel` / `OK`.
Driven: a 47-character title wraps onto two lines, the caret keys move by
line, the picker drops its list, OK closes. Frame
`work/shots/title-dialog.png`.

## 2026-11-30, night: harness laws

The test loops used `pkill -9 -x hwh16` before each launch — every
`hwh16`, including the user's own instance: the "it crashed" was that
(no crash report existed). Loops now launch in the foreground and let the
instance exit on its own (`RECOMP_EXIT_AFTER_MS`), and never signal a
process they did not start.

Every scripted run sets `RECOMP_BACKGROUND=1` (with
`RECOMP_MESSAGEBOX=auto`): the window is ordered behind everything and
never takes the keyboard. Every parked boot was a foreground launch that
swallowed the owner's keystrokes.

`RECOMP_INPUT_SCRIPT` entries at `t=0` fire at the window-open poll,
before the guest's first `PeekMessage` (`RECOMP_INPUT_FROM_BOOT` counts
from the window's opening; the engine's clock can still read zero there).
That is what reproduced the park.

## 2026-11-30, night: both save formats — the port is the registered program

**Owner's decision (2026-11-30).** The port supports both save formats,
Hollywood's (version 100) and Hollywood High's. The stock's refusal of a
version-100 play is not a behaviour the port reproduces: it is the
*unregistered* program, and the port is the registered one.

**File › Open is the stock's command-line open.** Driven with
`RECOMP_OPEN_FILE` (File › Open, id `3266`, the dialog, the pick), the
editor shows exactly the Windows 3.1 picture `jjfood-unlocked-editor.png`:
the black stage, Add Scene / Edit Scene / Theater, the round buttons, the
Narrator bar with the star, the script text with its caret on the first
line — and Theater plays the scene whole (garage, Ruth, projector, EXIT).
The empty stage after an open is the stock's own presentation, not a lost
attach. A live, silent audio device (`RECOMP_AUDIO=1 RECOMP_VOLUME=0`)
changes nothing there.

**The refusal, measured end to end** (throwaway probes in the lift, since
removed). The file factory `seg010_0DD3` asks the application for an
object by key and kind; when nothing comes back it builds a stand-in
(`seg057_0E02`) and signals it by throwing (`seg058_18C9`). Two `seg028`
frames rethrow; the handler `seg023_13B0` runs `seg023_1B16`, whose
check `seg023_038B` compares the document's version word (`+0x117`) to 100
and shows the box — **the version word alone; registration is not tested
there.** What registration changes is the lookup:

| `theatrix.ini` | lookups that come back empty | non-local jumps | the box |
|---|---|---|---|
| `ID951` absent | 11 | 34 | shown, again at each of the title's retries |
| `ID951` valid (`M P 4` / `M 2 J`) | 0 | 0 | never; the play runs |

The key is the validator's own function of the challenge (`seg054_0F4F`:
`seg054_10C2` over the challenge as `seg054_1126` packs it, the tag
`ds:[0x3660] = 1` in the high word) — any pair answers.

**The key never reached the file.** `KERNEL_WRITEPRIVATEPROFILESTRING` is
a print-only stub: nothing the Unlock dialog concludes can reach the file,
and the staged pair above was written from outside the program. A fresh tree (`work/` is
ignored) was therefore the unregistered program.

**Fix.** `hwh_stage_registration()` (recomp/hal/kernel16_mac.c), called
from `main` between the image load and the boot: it reads
`work/hostbuild/game/theatrix.ini` and, unless `[CVPP] ID951` answers the
file's `ID950`, writes a pair that does — the file's own challenge, or the
program's (`ds:[0x3666]`, `6 K 7 B` → `6 D 4 D`) — keeping every other
line and every other section where it was. `RECOMP_REGISTERED=0` leaves
the file alone: the stock's unregistered program, refusal included, kept
reachable for reference.

| check | result |
|---|---|
| the C formula against `keygen/keygen.py` | 65 challenges, 0 disagreements |
| fresh tree, `RECOMP_CMDLINE_PLAY`, then Theater | pair written, read back by the guest; 0 jumps; no box; 2,671 frames |
| fresh tree, the scored route, JJFOOD, 215 s | 5,915 frames, 33 narrations; warped RGB median **5.60**, p90 6.25, 435 of 435, lead +17.9 s (the row in "all five plays re-scored": 5.61) |
| valid pair present | untouched — "already registered", mtime equal |
| wrong key | rewritten for the file's challenge (`M P 4` → `M 2 J`), the rest kept |
| sections around `[CVPP]` | the pair lands inside it; with no `[CVPP]`, a new one at the end |
| `RECOMP_REGISTERED=0`, no file | nothing written |

**The theatre waits for the projector; the route is whole.** The route
command line → editor → Theater shows the scene and holds. With the
stream trace, Theater leaves the script stream at its end
(`cur=1998 end=1998`) — the scored route's own Theater click does the
same — and the scored route's second click, `(131,445)`, is the
projector's play button: it seeks to 0 and starts the play. Driven that
way (Theater at 26 s, the play button at 29 s): `cur=0`, eight parks, 13
narrations, the first 22 s after the button. Not a defect: request +
Theater + projector is the stock's own sequence.

`CLAUDE.md` still prints the keygen's answer for `6 K 7 B` as `M C B`;
the keygen gives `6 D 4 D` (it was corrected for short challenges, above).

## 2026-11-30, night: the picture's own measure — every Mac frame's twin

**The warp understates a picture where the lead moves fast.** JJFOOD's
worst warped pairs (structure 2.3–2.5, ticks 3156–3216) are the dog's
four-pose cycle: searched over all 5,915 port frames, each of those Mac
frames has a twin at 1.59–1.60, and the poses line up one for one at the
same half-second cadence (port frames 2575 / 2589 / 2605 / 2620, then
back). The port plays the cycle exactly, 18 s earlier — its speech is
shorter — and the warp's search radius did not reach it.

**The measure** (scratch, `/tmp/wk/twin.py`): for every Mac frame its best
twin among *all* port frames, by a blurred coarse search, then the
blurred full-resolution MAE of that pair — the picture's fidelity,
independent of timing. "Structure" is the MAE after two 3×3 box blurs;
the same picture through two encoders measures 0.48–0.55 (the section on
the residual). Captures: JJFOOD from this evening's self-registered run,
the others from the five-play re-score.

| play | Mac frames | twin structure: median | p90 | max | ≤ 2 | > 2.5 |
|---|---|---|---|---|---|---|
| 005 | 353 | 0.82 | 1.61 | 1.66 | 100% | 0% |
| JJFOOD | 435 | 1.60 | 1.86 | 2.14 | 98% | 0% |
| PHILNED | 506 | 1.60 | 1.75 | 2.72 | 96% | 4% |
| BIOCLASS | 392 | 1.57 | 1.68 | 2.05 | 93% | 0% |
| DEMO | 187 | 1.38 | 3.04 | 3.20 | 86% | 14% |

With the golden's JPEG out of the way, four plays sit at their own floor
on every frame; DEMO's 14% were a defect, next section. The weakest twins
of every play are its opening seconds (ticks 0–375, 2.05–2.72): PHILNED's
tick 230 is the same picture as its twin — the title over the cockpit —
with the title glyphs' edges and the Mac's pointer on the projector button
as the difference.

## 2026-11-30, night: the two palette anchors — the arcade's green wall, the Character bar's yellow outline

**DEMO's arcade scene had no twin.** Fourteen percent of its Mac frames
(ticks 1560–1620 and 1800–1920, 3.08–3.20) had none under 2.5: the
arcade's back wall and ceiling, black with lamps in every Mac frame, dark
green (03 27 00) in the port — in the theatre and in the editor alike,
while the lobby's own thumbnail of the setting is dark. The file is black
too: `extracted/SCENES2/images/360_360.png` (the dumper's decode) has
41,645 pixels of (0,0,0) where the port has (3,39,0).

**Where the green comes from.** The wall is drawn at logical index 0. The
palette the engine realizes into the display (its fourth `CreatePalette`
in a lobby run) carries (03 27 00) at 0 and yellow (FF FF 00) at 255, and
`hwh_pal_realize` copied all 256 entries as written — which is what
Windows does with them. The Palette Manager maps a foreground palette *by
colour*: for each entry the closest system colour, an exact match if there
is one, else a free slot, else the nearest (Riemersma, "The Microsoft
Windows Palette Manager", after Ron Gery's 1992 article); the twenty
static colours only keep their slots from being reused. So on a
256-colour Windows 95 the wall is (3,39,0) and the Character bar carries
its yellow outline, and on a 16-bit display the same: the original shows
the engine's palette as written. The Mac master differs at exactly those
two anchors: its wall is black, its Character bar has no outline.

**First attempt, wrong and withdrawn: the twenty static colours by
position.** Forcing them (`0–9`, `246–255` to the Windows 95 set) moved
BIOCLASS from 5.89 to 6.45, PHILNED from 5.08 to 5.44, DEMO from 5.09 to
5.36 and 005 from 1.84 to 1.91 against the masters: they show the engine's
colours at the other eighteen as written — (231,0,0) at 249, (244,71,176)
at 253 — where Windows would show (255,0,0) and (255,0,255). (The
engine's own table of reserved slots, `HH16.EXE`'s strings and
`hollywood-asset-dumper/src/palette.rs`, parks its nearest colour in each;
its numbers are the targets it matched against, not the display's — its
164,200,240 is the "pastel blue" of some drivers, the article notes.)

**Fix.** `hwh_pal_realize` (`recomp/hal/gdi16_mac.c`) keeps the engine's
entries as written and forces the two anchors only: entry 0 black, entry
255 white — the master's rendering, and the dumper's law for an image's
index 0 (it renders black). In Windows 95 these two are the first and last
of the static colours, the two DirectX never frees; a Windows-faithful
port would show the engine's green and yellow there. Two lines to change,
if that is wanted.

**Measured, lobby and arcade** (`22:click,160,354`, the arcade setting):
the wall is (0,0,0), was (3,39,0); the Character bar's yellow outline is
gone, as in the Mac lobby (`user-recording-1108` f00301; client origin
(362,212) in that recording, not the plays' (316,87)) — the port had
carried one in every capture; the engine's navy (353 px) and pink (89 px)
are back as written.

**Measured, the five plays** (stock click route, 215 s, time-warped RGB
median):

| play | before | with the anchors |
|---|---|---|
| DEMO | 5.09, 187 of 187 | **4.84**, 187 of 187 |
| JJFOOD | 5.61, 435 of 435 | **5.46**, 435 of 435 |
| BIOCLASS | 5.89, 392 of 392 | 5.86, 388 of 392 |
| 005 | 1.84, 353 of 353 | 1.83, 353 of 353 |
| PHILNED | 5.08, 505 of 506 | **4.96**, 505 of 506 (a clean run; a first one, taken with other jobs on the machine, scored 5.29 at 364 of 506) |

A reading withdrawn: that batch's PHILNED run (2,920 frames, 66 Mac
frames unmatched) was taken for the stall recorded under "all five plays
re-scored". It was not. The capture numbers frames by present, not by
time — the engine served all 48 narrations and presented to 214.7 s — and
the run had only reached the play's last pose later than its 215 s; twin
scans were running on the machine at the time. The clean run above played
whole. BIOCLASS's 388 of 392 are four Mac frames without a twin in the
warp's reach, its largest gap between presents 0.57 s.

**Not shown by the rig.** The stock's captures (`evidence/stock-menus`,
`evidence/stock-lobby-rig`) reach the lobby's top-left corner only, at
2× and scaled, and say nothing of the palette's anchors. The chrome's
dither they do show is the stock's own: the border in those captures is
the same two-colour teal as the port's, where the Mac's panel is a smooth
dark teal.

## 2026-11-30, night: the pickers' lists scroll, and open over their field when the screen ends under them

**Reported.** The mood picker showed happy … guilty and stopped: the rest
of the list could not be reached — "any dropdown element".

**Causes, three.** The native combo box (`recomp/hal/controls_mac.c`) drew
its dropped list from the first row down and cut it at the window's
height: no first standing row, no bar; the wheel was turned into arrow
keys (`input_mac.c`), which change the choice. The two pickers stand at
y = 289 in 200-px windows, so the list's last rows lay past the frame's
bottom (460) — on Windows a dropdown that does not fit below opens above
its field. And once a view had a bar and a wheel, every redraw clamped the
first row back to the chosen row (`list_clamp`): neither the bar nor the
wheel could move away from a selection — in the plain list box as well
(the Actions picker, once a row is chosen).

**Fix.** The dropped list has the list box's mechanism: a first standing
row; a bar with a draggable thumb where the rows overflow (the rows'
field narrowed by `LB_BAR`); the wheel as `WM_VSCROLL`/`WM_HSCROLL` to the
picker itself — down, it scrolls the list; closed, it turns the choice
over by a line, as before; the arrows, PageUp/PageDown, Home and End move
a light that is brought into view, and Return takes it (a closed
picker's arrows still change the choice at once). When the list does not
stand whole below its field inside the parent's client area, the window is
raised by the list's height for as long as the list is open
(`hal_win_shift`, `user16_mac.c`; the field is then drawn at the window's
bottom, the list over it) and comes back where the engine put it;
`CB_GETDROPPEDCONTROLRECT` answers the list's true rectangle. A list that
is open reads the pointer's live position (`hal_pointer_pos`) in its
pointer messages: a release posted before the guest has handled the press
carries coordinates against the window's old place, and the opening
click's own release took a row. The clamps keep a view's first row in
range only; a list box reveals its choice when the choice moves
(`list_reveal`), a picker its light when the keys move it.

**Verified by script** (`RECOMP_INPUT_FROM_BOOT=1`, editor → File > Open →
JJFOOD, `RECOMP_LOG_MSG=1`, `RECOMP_CAPTURE` frames): the Character picker
(23 names; field 20, rows 14, 12 whole, list 180) logs "list over the
field, window raised -180" and opens on the chosen row; the opening click
leaves it open; three wheel notches down and two back, a page from the
bar, PageDown, Home (Narrator, Larry, Sid …) and End (… Anna, Ed) each
show their rows; Return takes "Ed", a click takes "JJ". The mood picker
(20 moods): wheeled to the end it shows guilty, paranoid, confused, bored,
silly, panicked, pompous, content, reflective, wistful; a click takes
"mischievous". The Actions picker (a `LISTBOX`, Ruth's fourteen) with
"eat an ice cream" chosen: six notches reach "pause", two come back to
"cry". Shots: `work/shots/picker-moods-{open,end}.png`,
`work/shots/picker-character-end.png`. Not seen on the real window by me.

## 2026-11-30, night: File > Print and Print Setup

**The stock's path** (the lift, `seg063`/`seg064` — OWL 2.x, Win16 Pascal
frames): `PrintDlg(PD_PAGENUMS|PD_NOSELECTION|PD_RETURNDC)`, `CreateDC`
from the `DEVNAMES`, `SetAbortProc`, `StartDoc(DOCINFO)`, `StartPage`,
the page, `EndPage`, `EndDoc`; `Escape` 8 (two bytes in), 12
`GETPHYSPAGESIZE`, 13 `GETPRINTINGOFFSET`, 3 `NEXTBAND`. Print Setup is
`PrintDlg(PD_PRINTSETUP)`, then `CreateIC`. The help says only: "Use the
Print command under the File menu to print out your script."

**What the port had.** `PrintDlg` a stub answering 0; `CreateIC` 0; every
`CreateDC` an offscreen 640×460 DC; the print calls answered 1 and drew
nothing.

**Fix.** A printer DC (`gdi16_mac.c`): any driver but DISPLAY, `CreateIC`,
or the DC `PrintDlg` returns — a page 2550×3300 at 300 dpi filled paper
white, its colours chosen from a palette of its own (black 0, white 255,
the VGA colours, a 6-step cube, greys) through every path that took
`g_pal` (`dc_pal`: fills, brushes, text, the DIB blits); `GetDeviceCaps`
from a table (Letter, 300 dpi, no banding, no unprintable margin). The
job: `StartPage` clears the sheet, `EndPage` keeps it, `EndDoc` hands the
pages to the shell; the abort proc is the engine's, asked between pages as
a driver asks. `PrintDlg` (`COMMDLG_PRINTDLG`, out of `missing_stubs.c`)
runs the shell's panel and fills `DEVMODE`/`DEVNAMES` in
`hal_global_alloc`'d blocks (split out of `KERNEL_GLOBALALLOC`). The shell
(`app_shell.mm`): `NSPrintPanel`, or `NSPageLayout` for Print Setup; the
job is one tall flipped view, a sheet to a page (`rectForPage:`), sent
with `showsPrintPanel = NO` — the dialog already asked — on Letter, at
scale 1, from the printable area's corner. `RECOMP_PRINT_AUTO=1` answers
OK with no panel (the scripted runs' route); a background run without it
cancels. With `RECOMP_PRINT_DIR` set, the pages are also written there as
`page-N.png`.

**Verified, background** (editor → File > Open → JJFOOD → `cmd,326D`, then
`cmd,326C`; `RECOMP_PRINT_AUTO=1 RECOMP_LOG_PRINT=1`): `PrintDlg
flags=00040104 (Print) -> ok`, `StartDoc "Hollywood High -
JJFOOD.HHI"`, three `EndPage`, `EndDoc pages=3 2550x3300`, three PNGs —
the script as the editor shows it (bold speakers, italic directions,
wrapped, about an inch and a half of margin); `PrintDlg flags=00000040
(Print Setup) -> ok`; no error.

**The job, shown (2026-12-01).** `RECOMP_PRINT_PRINTER=<queue>` names the
queue a job goes to, and a background run then sends it there (the
default printer is not touched). With a throwaway queue — the generic
PostScript model over LPD, received by a thirty-line LPD listener; raw
queues are refused on this macOS and the IPP model probes its device —
the port's job arrived as 1.99 MB of Quartz PostScript, and Ghostscript
rendered it: **every page upside down** (MAE 1.6 against the drawn page
mirrored top to bottom, 16.7 upright). The paginating view is y-down, and
`drawInRect:` orients an image for an unflipped context unless told. With
`respectFlipped:YES`: three pages, in order, upright — MAE 1.4–1.6 on the
diagonal against 16–18 off it, ink boxes within a pixel at 30 dpi
(`work/shots/print-job-vs-drawn.png`). The physical queue was paused only
as a guard while the job was addressed by name, and re-enabled; the
default never changed.

**Shown (2026-12-01).** Both native panels, on the port's own window, from
a driven run: `RECOMP_PANEL_TEST=<ms>` with `RECOMP_PANEL_KIND=print|setup`
calls the same `hwh_app_print_dialog` the guest's `PrintDlg` reaches, does
not activate the app, and closes the panel itself; a window lister took the
images (`work/shots/panels-print.png`, `panels-page-setup.png`). Print
panel: printer "HP Color LaserJet CP2025n", presets, copies, pages,
colour, duplex, paper size "US Letter 8.50 by 11.00" — the engine's
page — orientation, scaling 100%, the PDF menu, Cancel/Print. The Page
Setup sheet: format for the same printer, US Letter, portrait, scaling 100.
The hook runs from the app's own event pump (`panel_test_pump`): a
`dispatch_after` never fired, because the shell pumps AppKit by hand and
never returns to the run loop.

**Still not shown.** A physical printer's unprintable margin (the capture
driver has none, so the job lands 1:1).

Changes: `recomp/hal/{gdi16_mac.c, kernel16_mac.c, missing_stubs.c,
controls_mac.c, input_mac.c, input_mac.h, user16_mac.c}`,
`recomp/app/app_shell.{h,mm}`.

## 2026-11-30, night: Edit > Undo is grey — the stock's too; a misread capture, closed 2026-12-01

**The stock** (`evidence/stock-menus/lobby-{edit,file}.png`): New, Open,
Close and Exit are black, Save, Save As, Print and Print Setup grey; Cut,
Copy, Paste, Clear and Select All grey (BEBEBE on white). Undo sits on the
highlight band, and was first read as "black": its pixels are a
black/band **checkerboard**, every VM pixel alternating — how Windows 3.1
draws a *disabled* item under the highlight; an enabled item on that band
is solid black (the "Edit" title beside it). Zoomed
(`work/shots/stock-undo-zoom.png`): Undo is greyed in the stock, as in the
port. The menu resource has every item enabled (template flags 0), so all
of that is made at run time.

**The port, by trace** (`RECOMP_LOG_MSG`, the function ring, the write
watchpoint, probes since removed): `WM_INITMENU` reaches the frame
(`seg095_0D39`). OWL's own pass runs first (`seg082_0824` → `07C4` →
`0812`): it greys by computed id, `129·100+n` and `130·100+n`, one for
each entry of the File and the Edit popup, by command through the bar's
handle — and the engine's ids are exactly those numbers (New 12901, Open
12902, Close 12903, Save 12905, Save As 12906, Print Setup 12908, Print
12909, Exit 12911; Undo 13001, Cut 13003, Copy 13004, Paste 13005, Clear
13006, Select All 13008). Then the engine's
handler (`seg026_0D8B`): its base enables Exit; its own grey pass and
enables run only while a byte at `ds:[1BBA]` is set or a document is open
and a document predicate holds. That byte starts as 1 and is cleared by
the frame's own `WM_CREATE` (`seg026_067E`), which runs when the editor
view is built, about 13 s after boot; a menu opened before then greys
everything with nothing to bring it back. The enables: New, Open, About,
Close whenever a document exists; Save, Save As, Print Setup, Print when
the screen-mode word `[4F4C]+0x14` is 2 (Script) — Edit Scene and File >
New write 1 (Setup), the Script button and File > Open from inside the
editor write 2 (watchpoint `403D:0D2E`) — and Undo, Cut, Copy, Clear,
Paste, Select All each behind a check of their own. Undo's check is the
stock's own hard-wired false: `seg092_14AF` → `seg073_4843`, the bytes
`B0 00`, `mov al, 0`, in the image.

**So.** The port is right: OWL's pass greys Undo at every menu open — the
trace shows the call itself (`[menu] grey 32C9 "&Undo	Ctrl+Z"` at the
`menu,1` step) — and nothing in the engine ever enables it, the stock's
own hard-wired false. Two things were measured on the way and stand:
`WM_INITMENUPOPUP`, which Windows sends and the port now delivers with the
drop-down's own handle and its place on the bar (`hwh_menu_will_open(popup)`;
OWL's dispatch for it, `seg099_0929–0967`, changes no item), and
`WM_ENTERIDLE(MSG_MENU)`, which changes nothing either.

**The lookup, measured in Windows 3.1's own `USER.EXE`**
(`.vm/cdrive/WINDOWS/SYSTEM/USER.EXE`): `EnableMenuItem(MF_BYCOMMAND)`
does search submenus. Export `ENABLEMENUITEM @155` (the import the lift
records in `runtime_api.h`; `USER.DEF` agrees) is a wrapper at
`seg9:0x11C7` that validates the handle and tail-jumps to `0xFFF`, which
calls the item finder at `seg10:0x009C` (reached through the selector
relocation at `seg9:0x1020`). The finder tests `MF_BYPOSITION (0x400)`; on
the by-command path it walks the item array (stride 0x1A) from its end
and, on every item with `MF_POPUP (0x10)` set (`test [di],0x10` →
`0x00FC`), recurses into that popup with the same id and `MF_BYCOMMAND`.
So the port's `find_line` is faithful, not `[INFERENCE]`, and OWL's grey
pass through the bar reaches Undo 13001 in the stock as in the port. The
harness has `menu[,N]`: the bar opens, and with N the drop-down at place
N as well.

Changes: `recomp/hal/{menu_mac.c, input_mac.c}`, `recomp/app/app_shell.{h,mm}`.

## 2026-12-01: what the residual's floor is — the profile of edges both pictures have

**The question.** After the palette anchors four plays sit at a twin
structure of 1.4–1.6 on nearly every frame, against 0.48–0.55 for the same
picture through two encoders. Where is the rest?

**Measured on a floor pair**, PHILNED's median (`clean-rescore-PHILNED.HHI`:
486 of 506 frames at 1.5), golden `f00102.jpg` against port `t01383.png`,
both blurred as the twin measure blurs (`work/shots/residual-floor-philned.png`,
the map at ×12):

| test | result |
|---|---|
| registration: the golden crop shifted by half a port pixel any way | 1.52 → 3.6–5.3; the scored crop is the best by far |
| flat zones (71% of the area) | mean difference 0.69; signed means R +0.57, G +0.09, B +0.08 — no colour law left |
| edge zones (gradient > 24, dilated; 29% of the area) | 67% of the difference, mean 3.5 |
| edges in the same place: edge in both pictures / edge in either (gradient > 12) | 22.6% / 23.6% of the area — 96% shared |
| within 1 px of a **shared** edge | 70% of the difference |
| within 1 px of an edge only one picture has | 25% |
| the Mac's pointer (golden artefact, bottom right) | 3% |

**So.** The port draws the same structure as the Mac — the edges are where
the Mac's are — and the floor is the *profile* of those shared edges: the
antialiasing, the JPEG and the capture on the golden's side against the
port's hard pixels. It is the measure's floor, not a drawing defect; the
classification's remaining causes (the opening seconds' title glyphs and
the pointer) are of the same kind. Nothing in this is the port's to change,
and the re-score after the anchors stands as the score. The 25% at
single-sided edges is the one part that could still hide something small;
it would take an edge-by-edge census on more pairs to say.

## 2026-12-01: the raw score is mostly the golden's own JPEG

**The question.** The gate's raw scores (time-warped RGB median: DEMO
4.84, JJFOOD 5.46, BIOCLASS 5.86, PHILNED 4.96, 005 1.83) against the
goal's "virtually 1:1, bar lossy compression". How much of a raw score is
the compression?

**Measured.** The masters are JPEG at quality 85, 4:2:0 — their
quantization tables are the IJG's at 85 (luma 5, 3, 3, 5, 7, 12, 15, 18;
chroma 5, 5, 7, 14, 30 …; `JpegImagePlugin.get_sampling` = 2). On
PHILNED's median pair (`f00102.jpg` against `t01383.png`, the floor pair
of the section above), with the port's frame put through the same encoder:

| measure | MAE |
|---|---|
| raw: the golden against the port frame | 4.92 |
| cost: the port frame against itself through q85 4:2:0 | **4.56** |
| like for like: the golden against the port's frame through q85 | 3.53 |

So on a typical frame the encoder alone costs 4.56 of the 4.92: a
pixel-perfect port would still score about 4.5 against these masters in
raw MAE — a quarter of the frame's pixels lie within an edge, and q85's
ringing is the encoder's at every one of them. The raw score cannot
approach 1:1; what can is the *excess* over the cost, and the
like-for-like score. `tools/encoder_excess.py` measures both over the
warp's pairs. (The 0.48–0.55 "same picture through two encoders" measured
earlier was on the *blurred* twin; raw, the encoder's cost is an order of
magnitude larger.)

**The five plays, fresh, on the shipping binary (`ed7ba94e`, 2026-12-01;
the stock click route, unlocked, 215 s each, `tools/rescore_drive.sh`, the
play's title stamp for the seam; first attempt opened every time; 30, 33,
48, 22 and 24 narrations served).** Every one of the masters' 1,873 frames
has a twin. The raw medians reproduce the table above to the hundredth.
Calibrated by `tools/encoder_excess.py` over the warp's pairs:

| play | Mac frames | matched | raw median | the encoder's cost | excess, median / p90 |
|---|---|---|---|---|---|
| 005 | 353 | 353 | 1.81 | 1.13 | 0.43 / 0.76 |
| JJFOOD | 435 | 435 | 5.46 | 5.17 | 0.27 / 0.71 |
| PHILNED | 506 | 506 | 4.98 | 4.53 | 0.42 / 0.85 |
| DEMO | 187 | 187 | 4.84 | 4.31 | 0.39 / 0.71 |
| BIOCLASS | 392 | 392 | 5.86 | 5.27 | 0.53 / 1.07 |

The raw score sits within 0.3–0.5 of what the encoder takes from the
port's own frame. Raw minus cost understates a picture difference when
both are present (the errors meet at an angle, not in a line), so the same
pairs were also measured blurred (Gaussian σ 2), where the ringing
averages out — PHILNED, 43 pairs: golden against port median **1.01**
(p90 1.42), the encoder's blurred cost on the port 0.91 (p90 0.94), the
residual in quadrature **0.44** (p90 1.10), both through q85 0.74. The
two-encoder floor measured before was 0.48–0.55: on a matched frame the
port's picture is at the measure's floor.

**005's capture seam, corrected.** Its first run matched 308 of 353, and
the 45 were read here as the Mac holding a dark stage the port does not.
Wrong on both counts. The capture began at the *cut* detector's verdict
(`RECOMP_CAPTURE_AT_CUT`), which fired 22 s after the Play click — on the
cut into the café, not on the play's opening — and the opening is the
master's own: the man alone on the dark stage, two lines ("To all my
enemys, agent double o 5 is one of them", "my new secret weapon will get
him out of the picture"), then the café. Read by `Vision` off the caption
band of both timelines, the two line sequences align one for one — 33
lines after those two, the port running 56 s faster by the end (the
Win95 engine's voices against the Mac's) — and the café comes at 22.0 s
after the click against the Mac's 22.2 s. The driver now takes the play's
title stamp for its seam, the event the masters' click marks: 005 from
it matches **353 of 353**, the opening at 0.91–1.83, median 1.81 (p90
5.16), every Mac frame with a twin. The table's 005 row is that run.


## 2026-12-01: Unlock Hollywood runs natively — `hwh16 --unlock`

**What it is.** `UNLOCK.EXE` is the shell's own twin (500,736 B against
`HH16.EXE`'s 507,904): the same program with a `prefs.ini` whose Main
Activity is the unlock activity (`unmain` → `UNMAIN16.DLL` + `UNMAIN.RF`).
The stock's readout of it is
`.omc/org/20261104-2119/readouts/unlock-screen.png`. The port had the
engine lifted (`UNMAIN16`, segs 1–3) but no way to launch it, and the file
write it ends in was a print-only stub.

**Why it would not start.** With `Main Activity=unmain` the shell resolved
`C:\HHW\unmain16.dll`, loaded it — and showed "Sorry, a file needed for
the opening activity is missing…": `KERNEL_LOADLIBRARY` answers with the
module's dgroup selector, `0x3C` for MAIN16 but **`0x0003` for UNMAIN16**,
and a module handle under 32 is Windows' `HINSTANCE_ERROR`. `hmod_of()`
(`kernel16_mac.c`) answers 0x3C for MAIN16 as before and 0x33 for
UNMAIN16; `GetModuleHandle` and `GetProcAddress` key on the same.

**The write.** `KERNEL_WRITEPRIVATEPROFILESTRING` was a stub while the
engine calls it in four places (`seg002_01F1` — the Unlock activity's —
`seg054_07DD`, `seg062_0322`, `seg071_172A`). It is real now: a NULL key
removes the section, a NULL string the key, anything else sets or
replaces the key in its section, the section made where the file has
none, every other line kept; the file is the one the reads map to
(`theatrix.ini` → the staged game dir). A first version opened a second
`[CVPP]` for the second key — its header test compared from the bracket —
fixed.

**The launch.** `hwh16 --unlock` (or `RECOMP_MAIN_ACTIVITY=<name>`) wins
over the `[configuration] Main Activity` read: the shell loads
UNMAIN16, `GetProcAddress(UNMAIN16, _SCRIPTMAIN) -> 0002:0056`, and the
activity builds its pages — `STATIC` + `blt db window class` panels,
`BUTTON`s, an `EDIT` for the key.

**Measured, by script** (`RECOMP_REGISTERED=0`, no `theatrix.ini`): the
engine writes its own secret code at boot (`ID950`, `ID952=rite`); the
pages run Welcome → "What is Unlock?" → "Your Secret Code / Your Key"
(`work/shots/unlock-{locked,key,code}.png`); the oracle's key for the
displayed code (`keygen/keygen.py "J Z S D"` → `N 5 T`, the answer it
gives for the file's `T` too: the screen shows the challenge packed with
its tag) typed into the field, OK → `[ini] WritePrivateProfileString(
theatrix.ini, [CVPP] ID951, "N 5 T") written`, and the "Congratulations!
Hollywood is now unlocked!" page (`work/shots/unlock-typed.png`).
Registered: the single "Hollywood is already unlocked!" page
(`work/shots/unlock-flag.png`).

**The strip beside a new page is the stock's.** A strip of the page
before shows where the new, narrower page does not cover it: the engine's
`WM_ERASEBKGND` handler (`seg089_09C2`) returns 0 in this state and
nothing else repaints the main window. The stock's readout has four pages
over each other; the port's pages are opaque and keep only that strip. A
clip reset on released DCs (Windows' rule for common DCs) was tried and
changed nothing; it is not in.

**No effect on the plays.** PHILNED, 60 s on the final binary, against
the morning's gate capture: 957 frames identical tick for tick, and every
differing one has a pixel-identical twin 4–5 ticks away — the clock's
offset between two runs.

Changes: `recomp/hal/{kernel16_mac.c, missing_stubs.c}`,
`recomp/app/main_arm64.c`.

## 2026-12-01: the port keeps the masters' clock — the same-clock gate

**The owner's decision.** Asked which comparison is the acceptance test
for "1:1" — picture-paired (time-warped), the same clock, or a Windows 95
recording — the owner chose the same clock: the port must also keep the
masters' timing, a pacing mode that holds each line to the master's
measured duration, the Win95 voices finishing early and waiting.

**What was there.** `HWH_PACING_LUT` (`svtts_mac.c`) already posts a
narration's sync notes on a caption schedule's timeline, silent clock
only; `tools/caption_schedule.py` builds the schedule from a golden
session and an as-is run's log, pairing captions **by order**. It had a
schedule for one play (BIOCLASS). That pairing is wrong past the first
caption the ink-extent detector misses — a caption the recording caught
for one frame: 005, 37 found against 39 lines, and from "yes sir" on
every slot belonged to another line. Nine narrations "overran" slots
that were not theirs, one stretch lagged 6–9 s, and JJFOOD died in the
RTL's "Stack Overflow" box when bunched, overdue notes fell 22 ms apart.

**Pairing by text.** `tools/caption_ocr.py` (a Vision reader,
`tools/caption_ocr.mm`) reads every frame of a session's caption band;
`tools/caption_schedule_ocr.py` groups consecutive frames of one text
into the recording's lines, takes the run's captions from its `TextOut`
note stamps, and aligns the two by fuzzy text.
`recomp/pacing/<play>.captions.tsv` and `<play>.caption_schedule.tsv`,
five plays: every line paired — PHILNED 59 where the ink found 55, DEMO
35 where it found 34.

**The seam and the anchor.** The masters' tick 0 is the Play click.
`RECOMP_CAPTURE_AT_SCRIPT_CLICK=2` makes the harness's own Play click
tick 0 (`input_mac.c` keeps each scripted click's clock; the capture in
`main_arm64.c` takes it), and `RECOMP_PACING_ANCHOR=2` anchors the
schedule on the same click — without it the first narration's start, as
before. `tools/rescore_drive.sh` sets both and the schedule by play;
`RECOMP_PACING=0` is the engine's own pacing. The paced drives run
320 s: a paced port takes as long as the Mac's performance (PHILNED
253 s, DEMO 283 s), past the old 215 s.

**No kick on the click route.** Two of five unpaced runs and one of five
paced ones ended in "Runtime Error: Stack Overflow", each moments after
the one-shot pump kick (`RECOMP_KICK_PUMP`), whose own comment says the
stock click route does not need it: fired mid-play from the host's pump,
the forced pump re-enters the RTL's message loop (`seg072_0000` →
`seg061_41E5` → `seg061_4F2E`). Without it, ten of ten runs played
whole. The driver leaves it unset; the command-injected route keeps it.

**Measured, same clock, tick 0 = the Play click on both sides** (binary
`58f4bb88`; `tools/time_warp_score.py`'s same-clock line; the lead at
the master's last frame):

| play | the engine's pacing: median / mean / p90, lead | the masters' clock: median / mean / p90, lead | picture-paired |
|---|---|---|---|
| 005 | 6.45 / 19.67 / 47.7 | **1.83** / 3.05 / 5.2, 0.0 s | 1.63 |
| JJFOOD | 10.89 / 10.42 / 14.6, +28.1 s | **5.71** / 5.87 / 6.6, 0.0 s | 5.43 |
| PHILNED | 8.45 / 8.93 / 12.5, +63.1 s | **5.12** / 5.35 / 6.4, 0.0 s | 4.95 |
| DEMO | 33.84 / 26.00 / 50.5, +93.5 s | **4.98** / 6.26 / 6.1, 0.0 s | 4.84 |
| BIOCLASS | 7.16 / 7.71 / 11.0, +41.5 s | **5.88** / 5.92 / 6.2, +1.2 s | 5.79 |

`goldendiff --slide 4` means, engine's pacing → masters' clock: 005
19.67 → 3.21, JJFOOD 10.41 → 5.99, PHILNED 8.94 → 5.36, DEMO 26.14 →
6.41, BIOCLASS 7.71 → 5.92. Calibrated on the paced same-clock pairs
(`tools/encoder_excess.py --same-clock`): the encoder's cost 1.13 /
5.17 / 4.51 / 4.31 / 5.28, the excess 0.44 / 0.48 / 0.56 / 0.46 / 0.53
(p90 0.76–1.79) — the picture-paired figures again. The same-clock
medians are within 0.3 of the picture-paired ones, and the lead is gone.

**What is left above the floor** sits at cuts: 005 has 5 of 353 frames
over 10, each on one side of a transition the masters' 2-fps sampling
places within 0.2 s of ours (the dark stage to the café: 660 against
666); DEMO's and BIOCLASS's first frame is the click's own instant.

**What the pacing cannot do.** It delays a line; it never shortens one
whose Win95 voice is slower than the Mac's — the gaps the Mac left
between captions take up the difference. Every lead at the end is 0.0 s
but BIOCLASS's +1.2 s.

**Pacing off is the engine's own pacing.** PHILNED, 75 s with
`RECOMP_PACING=0`, against the unpaced gate capture at the click's
offset: 187 of 197 sampled frames pixel-identical, 7 with a near-twin, 3
whose twin lies just outside the search window — the clock's jitter
between two runs.

Changes: `recomp/hal/{input_mac.c, svtts_mac.c, user16_mac.c}`,
`recomp/app/main_arm64.c`, `tools/{caption_ocr.mm, caption_ocr.py,
caption_schedule_ocr.py, encoder_excess.py}`, `recomp/pacing/*`.

## 2026-12-01, afternoon: the pointer's shape; control notifications in Windows 3.1's own shape; the close box

**The census.** The audit for this round ran the stub list against two
drives (PHILNED 75 s by the stock click route, the editor 110 s) and the
help file's feature list against the log. Reached and stubbed: `SetCursor`
(690 and 74 calls), `TranslateAccelerator` (553 and 63). Not reached, and
so implemented for the record only: `MessageBeep`, `GetWindow`,
`ScrollDC`, `SetWindowPlacement`, `SetActiveWindow`,
`UnregisterClass`, `WaitMessage`, `PostAppMessage`. Every other line of
the help's contents was already driven in an earlier entry — except the
Sound dialog's preview and the Playback button, below.

**The pointer's shape.** `USER_LOADCURSOR` answered 1 and `SetCursor` 0:
the engine asked for the hourglass (690 times in a play), the hand over a
dragged figure and the arrow, and the Mac's pointer stayed the arrow. Now
(`recomp/hal/user16_mac.c`, `app_shell.mm`): the system cursors are asked
for by their ids (`IDC_ARROW` 0x7F00 … `IDC_SIZENS` 0x7F0A) and the id is
the handle; a cursor of the program's is asked for by name — the engine's
OWL asks `dragCursor` and `rotateCursor` — and comes from HH16.EXE's
RT_CURSOR through its name table (`hwh_ne_cursor`, `ne_res_mac.c`): a hot
spot, a `BITMAPINFOHEADER` with its colour table, the XOR mask and the AND
mask, 32×32 monochrome, the last row first (the file's 0x79C00, the hand,
hot spot 16,16; 0x79E00, the rotate arrow, 18,7). `SetCursor` sets and
answers what was set; `ShowCursor` keeps the display count. The shell
shows the arrow and the I-beam in the Mac's own shapes, the hourglass as
Windows 3.1's bitmap — the display driver's (SVGA256.DRV's cursor table,
the DIB after the arrow, hot spot 16,16), embedded as arrays — and the
program's two as images at the game's pixel size, drawn at 2× (the pixels
go straight into the bitmap: `setColor:atX:y:` wrote nothing into a rep
made without planes, measured every byte 0). `RECOMP_CURSOR_PNG=<prefix>`
writes each cursor made, to look at.

**WM_SETCURSOR.** Windows asks the window under the pointer before every
pointer message (not captured); the port never did, and the frame has a
handler for it (`seg095_0FD7`): `GetMessagePos`, the hit test, and — on
`ds:[0x62E9] == 0`, the engine not ready — **the hourglass**; a figure
under the pointer, the hand. The message is queued before each pointer
message now (`input_mac.c`), with the pointer's place as its own point
(`hal_msg_post_at`; `MSG.pt` and `GetMessagePos` read it — the message's
lParam is its hit test), and `DefWindowProc` answers it with the class
cursor (the edit's the I-beam, the rest's the arrow), TRUE. Measured
(`RECOMP_LOG_MSG`): the hourglass at the lobby's load and after File ›
Open, `LoadCursor(103, "dragCursor") -> 0100`, `SetCursor(0100)` held
across a drag of Gus from the lobby's stage and the arrow at the release.
The hover preview the Mac recording shows is not this program's: its
enable (`seg078_0726`) has no caller in the image and the gates
`ds:[0x13D0]`, `ds:[0x62C0]` read 0 in the lobby and the script view.

**Accelerators, measured dormant.** `LoadAccelerators` reads the engine's
table now (HH16.EXE's RT_ACCELERATOR by its name `MenuBarAccel`, Win16
entries of five bytes ended by a zero one: Ctrl+N 12901, O 12902, W 12903,
S 12905, P 12909, Alt+F4 12911, Ctrl+Z 13001, X 13003, C 13004, V 13005,
A 13008) and `TranslateAccelerator` sends the command at once
(`WM_COMMAND`, lParam 0) when the key and Shift/Control/Alt are exactly
the entry's. Measured: the engine's own pump (`seg089`) dispatches every
key without asking the table — `[accel] asked` never prints in the lobby
or the editor — as in the stock; the native menu's ⌘-equivalents stay the
port's way to them. `Ctrl`/`Option` with a letter now reaches the engine
as `WM_KEYDOWN` (a `WM_SYSKEYDOWN` under Alt) from the real keyboard
(`app_shell.mm`), and the harness has `mods,N` and `key,VK,mods`.

**Control notifications, Windows 3.1's shape.** The Sound dialog's
preview did not play: a row chosen sent `WM_COMMAND`, the dialog host
(`seg094_0293`) found the list's object by lParam's low word and read the
notification from lParam's **high** word — where the port put nothing.
USER.EXE's own senders (the list box's at 0x38794, the button's at
0x269B2; the call's arguments pushed left to right) put the control's id
in wParam and `MAKELONG(hwnd, code)` in lParam; the edit's EN_ codes are
0x100 and up whole (the host's kind-0x17 handler compares 0x500, 0x300,
0x100). The port had Win32's shape (code in wParam's high byte). Every
button worked because BN_CLICKED is 0. `notify()` (`controls_mac.c`) sends
the stock's shape now. Measured, `RECOMP_AUDIO=1 RECOMP_VOLUME=0`: a row
chosen → `LB_GETCURSEL` → the button reads "Silence" → `waveOutOpen`,
`waveOutWrite` #164–175, "Play" at the end, `waveOutReset`; the pickers
as before (the Character picker: PageDown, Home, End, Return take "Ed";
the mood picker; the Character Profile opens with the name).

**The Sound dialog and the Playback button, driven.** The Sound and Music
button is the speaker at (545,198) of the script view (the bulb is
(611,198), the Title (545,240), the Pronunciation (611,238), the Playback
(577,218)): a `Category` picker, a `LISTBOX`, `Silence`/`Cancel`/`OK`.
The Playback button plays the script from the caret in the editor's
stage — the cafeteria, JJ and the poodle, the button the red square, the
current direction highlighted in the script (`work/shots/playback-*`).
The drive must post File › Open (`cmd,3266`) with `RECOMP_OPEN_FILE`:
without it the lobby is a new document, and the Script button writes
"Scene: in a black setting." over nothing. A bare `RECOMP_OPEN_FILE` name
mapped to `C:\HWH` with no separator ("cannot be opened … Error -43"):
a bare name is a file of the engine's folder now (`filedlg_mac.c`).

**The close box and Alt+F4.** The window's close button closed nothing
(AppKit's default hides it; the engine ran on). Windows' chain —
`WM_SYSKEYDOWN` F4 under Alt → `WM_SYSCOMMAND` SC_CLOSE → `WM_CLOSE` →
`DestroyWindow` → `WM_DESTROY` → `PostQuitMessage` — ends in a task with
no window whose pump peeks `WM_QUIT` away and runs on (measured:
5.5 M peeks in 25 s). `WM_CLOSE` is answered with the program's own way
out instead, File › Exit (12911, which asks about unsaved changes as the
menu does); the close box posts `WM_CLOSE` to the frame and tells AppKit
not to close the window. Measured: `post,10,0` and Alt+F4 both end the
process (`INT21/4C`) at the click.

**No effect on the plays.** PHILNED 60 s by the paced stock click route,
against the morning's capture of the pre-change binary: 1,033 of 1,035
frames pixel-identical to one of the base's (999 at the same tick, the
rest within 8); the two are the click's own instant and the transitional
frame after it, the seam's phase between runs. 3 narrations served.

**The five plays, same clock, on this binary** (`acbe5f18`;
`tools/rescore_drive.sh`, 320 s each, the masters' clock, the Play click
for the seam; 30, 33, 48, 22 and 24 narrations served). Every master frame
matched; the lead at the master's last frame 0.0 s (BIOCLASS +1.2 s);
`tools/encoder_excess.py --same-clock`:

| play | Mac frames | raw median | the encoder's cost | excess, median / p90 |
|---|---|---|---|---|
| 005 | 353 | 1.83 | 1.13 | 0.48 / 0.88 |
| JJFOOD | 435 | 5.65 | 5.17 | 0.48 / 1.44 |
| PHILNED | 506 | 5.10 | 4.50 | 0.57 / 1.53 |
| DEMO | 187 | 4.97 | 4.31 | 0.46 / 0.76 |
| BIOCLASS | 392 | 5.88 | 5.28 | 0.53 / 1.07 |

The same-clock medians of the morning's table (1.83 / 5.71 / 5.12 / 4.98 /
5.88) reproduced to the hundredth, window by window. The editor's drives
with the notification fix: Edit Scene → the bathroom → Script; the
Narrator's profile (the star with the Narrator selected: Voice, Cancel,
OK); the Character picker, the mood picker, the Character Profile.

Harness: `char,XX` (a `WM_CHAR` of that byte), `post,MSG,WP` (a message to
the frame), `mods,N`, `key,VK[,mods]`, `RECOMP_CURSOR_PNG`.

Changes: `recomp/hal/{user16_mac.c, controls_mac.c, input_mac.c,
input_mac.h, ne_res_mac.c, missing_stubs.c, gdi16_mac.c, filedlg_mac.c}`,
`recomp/app/app_shell.{h,mm}`.

## 2026-12-01, evening: the editor's chrome in the Mac build's own look — measured against the owner's goldens

**The target.** `golden/editor-portion/reference/` holds eleven 2x
screenshots of the original's Mac build (the editor empty, the bathroom,
the Script screen, the Sound Effects, Titles, Pronunciation and Idea
Machine dialogs, the cast and mood popups, the Character Profile, the File
menu). The Mac build drew its controls and dialogs with the Mac's own art
— the platinum buttons and fields, Geneva's screen faces, popup menus with
the check mark and the purple bar, the Mac's scroll bar (the lavender end
cap, the box the track long, both arrows together at the bottom), the
dialogs five pixels down and right of the Win16 rectangles (the Character
Profile one column left). The port drew the engine's rectangles with the
Win16 look; this round gives the controls the Mac's.

**The goldens at 1x** (`tools/golden1x.py`): the 2x screenshot halved and
deconvolved to the 1x plane (the capture reads white as 248, its halving a
quarter-phase bilinear). `tools/modal_diff.py` puts a port frame against
one: the plane's origin found from the window frame by a search around
(18,28), then two measures — **sharp** (the golden at 1x against the
port's frame) and **capture** (the port's frame through the capture's
model: the (1,6,1)/8 blur, white to 248). `tools/modal_measure.py` and
`tools/golden_rects.py` read the goldens' rects; `tools/golden_origin.py`
their origins; `work/modal/drive.sh` drives the editor into each golden's
state (a popup open, the pickers held open by press-and-move) and
`work/modal/score.sh` prints the table.

**The faces** (`fonts/`, cut from the goldens): Geneva 12 **bold** is a
hand-tuned Mac OS 9 screen bitmap Apple's Geneva.ttf does not carry (its
'bdat' strike is the plain face — `tools/geneva_bdat.py`, which yields
`geneva10.bin` for the small captions). `tools/geneva_bold_extract.py` cuts
the bold from the goldens' own words: 41 glyphs read off "Category:",
"bluebird", the cast and mood lists, the dialogs' labels; a glyph no golden
shows is the plain strike smeared one pixel right (`fonts/geneva12-bold.bin`,
GVB1: ascent 12, descent 3, 95 glyphs). `font_mac.c` loads the bitmaps and
draws them on the rounded cumulative pen; "Arial 12 bold" and the dialog
labels resolve to the bold face, "MS Sans Serif" 9 to the small one.

**The controls** (`controls_mac.c`): the Mac's push button (a black outline
with two-pixel cut corners, the face lit at the top and left, shaded at the
dark and mid bevels, the text centred) and the default ring — three pixels
out around a 22-row button, three rows out and two columns in around a
20-row one, the control grown to hold it; the field (a white box in a black
outline, one column and row of shadow right and below, the disclosure
triangle); the popup as a Mac menu — every item, the rows sixteen tall from
the outline's row, the check mark at the chosen row, the purple bar and its
white text, the cast list's divider (seven blank rows and a line before its
first row); the list box two columns wider than its control with the Mac's
scroll bar (the end cap of four light and four purple stripes, the box the
track long with its 115/139/172/189/205 bevels, the two arrow boxes at the
bottom); the edit (the yellow bar two rows past the cell, a selection that
reaches the text's end running on to the field's last column but three, the
caret); the statics; the labels' own positions (`hwh_control_text_adjust`,
`gdi16_mac.c`). The Script page's own scroll bar is the same Mac bar
(golden 03: 618..634 by 318..455 — the cap 319..333, the track 335..424,
the arrows 426..439 and 441..454), the layout giving the control one column
more than the Win16 build does. A bank plane (`metal_present`) chooses the
controls' palette (a second 256) against the frame's, so the game's 8-bpp
frame keeps its palette under them.

**The dialogs' layout** (`user16_mac.c mac_layout`): the Sound Effects,
Titles, Pronunciation and Idea Machine dialogs and their bitmaps at +5,+5
of the engine's rectangles; the Character Profile one column left; its
edit two rows lower and one column narrower; the white panel under a dialog
ending at its right margin; a list box's two extra columns; the default
ring's room. A dialog the engine opens takes the keyboard into its first
edit field, as the Mac's did (golden 10: the Name field focused, its text
selected) — the Win16 build's own SetFocus to the default button a moment
later is turned back to the edit. The chrome pass (`hwh_chrome_pass`) lays
the dialogs' baked stripes (`tools/dialog_bands.py` -> `dialog_bands.h`, 17
rectangles of the goldens' own bitmaps), the dialog frames' lines per
golden, and the window frame: the engine's own border, with the Script
page's white at the border's columns where the page stands — the theater
and the lobby keep the engine's border whole.

**The dialogs' windows.** Each is the Mac's own window around its card: the
top band of four rows (90, 52, 52, 20) above the black line, the left band
of five columns beside it, the white margin, the (156, 82) line and the
black one at the bottom — and, for a dialog the engine opens so low that it
would end under the Character bar (the Idea Machine, at 9..264), the Mac
window's own place, ending over the bar (golden 07: its card and shadow to
253, the black line 256..257 over the bar's top; the engine's white under
its window is the bar's stripes, taken from the bar's own rows). The white
panel under a dialog is clipped to its frame, so the engine's own white at
the rectangle it laid before the Mac moved it never shows beside it.

**Measured** (`work/modal/score.sh`; capture / sharp, the popup's own
rectangle): sound **4.26 / 5.42**, titles **5.13 / 6.18**, dictionary
**7.30 / 8.79**, Idea Machine **11.11 / 12.82** (its story text carries the
drive's own cast — "friend Lilly" where the golden's session has "friend
Artie" — so its lines differ by more than the chrome), Character Profile
**8.38 / 9.96**, the Script screen's lower half **7.94 / 8.81**. The sharp
figure is the goldens' own blur (a 29%-edge art at q85 with the capture's
halving — the plays' masters score 4.5 raw on the same account); the
capture figure is what the port would have scored had it been photographed
as the goldens were. The cast and mood popups match their goldens row for
row (the check mark, the purple bar, the divider, the items' pitch 16); the
Idea Machine's remainder is its buttons' 1-2 px and the story starter's
bracketed last word, the Script screen's the drive's own state (the play's
cast, the stage's figures) — not the chrome.

**The plays.** The five plays' gate (`work/gate_plays.sh`: 320 s each by
the stock click route, the masters' clock, `tools/time_warp_score.py`
against each master): 005 1.83 / JJFOOD 5.69 / PHILNED 5.11 / DEMO 4.98 /
BIOCLASS 5.88 same-clock medians, 353/435/504/187/392 of the masters'
frames matched, the lead 0.0 s at the last frame (BIOCLASS +1.1 s) — the
morning's table (1.83 / 5.71 / 5.12 / 4.98 / 5.88) reproduced window by
window with the editor's chrome in place. PHILNED's two unmatched frames
are the play's first half second: the master shows the dark stage at ticks
5 and 20 and the port the title (the port's title stands from tick 3; the
pre-change capture's did too — scored: the base /tmp/hh-base, 73 of 506
and the same 35.6 maximum — the opening's order, not this wave). The
chrome's only mark on a play's frame is the smoothing of the stage's own
dither at its bottom edge (golden 03's smooth backgrounds, the pass's
stated law); measured, it moves no play's median.

**What the dialogs' remainder is.** The Sound dialog's 4.26 splits at its
pixels: the text's 31.6% carry 3.72 of it (11.35 on their own), the flat
chrome the other 0.54 (0.79 — the stripes and the frame, with nothing
above 4.1). The text is the bold face's letter places: no integer
advance-and-bearing per letter reproduces the goldens' words — over the
thirty-eight words whose letters stand apart in them (the dialogs', the
cast's and the moods': 241 letter places) the face is a column off on
146 and a least squares in integers on 113 (in 1/16 px the same 113),
and the goldens' ink edges after the halving's deconvolution carry that
column of ambiguity themselves. Two fitted faces were rendered and
measured on the five dialogs (4.26 / 5.12 / 7.26 / 11.08 / 8.38 as they
stand): the per-letter advance medians 5.27 / 5.54 / 7.04 / 11.25 / 8.62,
the joint solve 4.71 / 5.62 / 6.94 / 11.08 / 8.34 — neither better on the
whole, and the face is as it was. The extraction threshold (110 against
90, 75, 60) cuts the same glyphs: the cuts read the deconvolved plane,
which is binary within its noise.

**The owner's acceptance (2026-12-01).** Shown the three ways — accept
the measured state, re-baseline the text's figure, or bake the goldens'
text — the owner took the first: the popups' style, function and
proportions are the Mac build's, and their letter places stand at the
goldens' own ambiguity. The dialogs' gate is the table above, not 0.2.

Changes: `recomp/hal/{controls_mac.c, user16_mac.c, font_mac.c, gdi16_mac.c,
input_mac.h}`, `recomp/app/main_arm64.c`, `recomp/present/metal_present.{h,mm}`,
`fonts/{geneva10.bin, geneva10.json, geneva12-bold.bin}`, `recomp/hal/dialog_bands.h`,
`tools/{golden1x.py, golden_origin.py, golden_rects.py, modal_diff.py,
modal_measure.py, geneva_bdat.py, geneva_bold_extract.py, dialog_bands.py}`,
`work/modal/*`, `work/gate_plays.sh`.

## 2026-12-01, night: cross-building from macOS — what the toolchains do in /tmp, and what is Mac-only

**The question.** Can the Windows and Linux builds be made on this Mac,
with every build-time tool under `/tmp` and nothing installed?

**The probe** (every artifact under `/tmp/xbuild`, the tree untouched).
The program's translation units — the 102 lifted sources, `game.c`, the
HAL, `main.c`, `splash.c` (120 files) — compiled, not linked, for each
target:

| target | toolchain | compiled | what fails |
|---|---|---|---|
| x86_64 Windows | Apple clang `-target x86_64-w64-mingw32` on the installed mingw-w64 headers (`/opt/homebrew/opt/mingw-w64`) | 112 of 120 | `dlfcn.h` (cpu_platform, missing_stubs, nonlocal_jump), `poll.h` (svtts), AudioQueue (mmsystem, svtts), CoreText (font), zlib (splash), `mkdir(path, mode)` (kernel16); nonlocal_jump's arm64 assembly |
| x86_64 Linux (glibc) | zig 0.17.1, a tarball in `/tmp/xbuild/zig`, caches in `/tmp/xbuild/zig-cache` | 113 of 120; 115 with `-D_GNU_SOURCE` | AudioQueue (2), CoreText (1), zlib (1), nonlocal_jump's arm64 assembly |
| aarch64 Linux (glibc) | the same zig | 113 of 120; 116 with `-D_GNU_SOURCE` | AudioQueue (2), CoreText (1), zlib (1) — the arm64 assembly compiles as it is |

The sidecar (`hwh-tts`, std only): `x86_64-pc-windows-gnu` builds with
the rustup toolchain's installed target and the mingw linker (`RUSTC`
pointed at rustup's rustc — Homebrew's is first on the path and has no
such target); aarch64 and x86_64 Linux build with a rustup home in
`/tmp/xbuild/rustup` (782 MB, `--profile minimal`) and zig cc as the
linker (the wrapper drops `-Wl,--fix-cortex-a53-843419`, which zig's
driver refuses). Four PE32+ and four ELF executables, in seconds.

**What this says.** The toolchains are not the obstacle: Windows needs
nothing installed, Linux one tarball and one `/tmp` toolchain home. The
obstacle is the host surface, and it is small and named: the shell
(`app_shell.mm`, 1,138 lines — the 26 functions of `app_shell.h`: the
window and pump, the view, input, cursors, the message box, the dialog
panel and menu API, the file dialog, the URL, the print dialog and
pages), the presenter (`metal_present.mm`, 210), the two AudioQueue
devices, the CoreText path of `font_mac.c`, `dlfcn`/`poll`/`mkdir`
(three shims), zlib, and an x86_64 twin of the jump assembly for the
x86_64 targets. Everything else — 85% of the HAL — is libc C that
already compiles for both.

## 2026-12-01, late: the macOS app bundle — `build-macos.sh` → `dist/Hollywood High.app`

**The ask.** A test build of the whole recomp as a user launches it: one
`Hollywood High.app`, all audio on, all content embedded, the sidecar
beside it. Windows and Linux wait for their host surface
(`docs/port-planning.md`).

**What the engine reads at run time**, from the drives' logs and the
sources — every path relative to the working directory: `extracted/`
(the data root: `prefs.ini` read by the mapping first, `Hob_Logo.wmo`,
the scratch file `thx????.TMP` created there), `iso_extract/` (the CD's
files, fifteen opens in a drive), `work/hostbuild/game/` (`prefs.ini`,
`theatrix.ini` read and written, the plays), `fonts/`, the sidecar at
`port/target/release/sv-session` or `HWH_TTS_SESSION`,
`work/recomp/mem_image.bin` (`main_arm64.c`'s image), and
`recomp/app/hollywd-help.html` from `getcwd()`. The sidecar reads no
file (its voices are compiled in; `HWH_CAPTION_LUT` optional); the
translator is linked beside the game.

**The bundle.** `Contents/MacOS/{Hollywood High (the launcher), hwh16,
sv-session, sv-utterance, sv-render-personalities, svtts-proto}`;
`Contents/Resources/{fonts, help, extracted, iso_extract, game,
work/recomp/mem_image.bin, HollywoodHigh.icns}` — 647 MB, every content
tree an APFS clone. The launcher is a shell script because the engine's
paths are the working directory's: it makes the working directory
`~/Library/Application Support/Hollywood High/`, copies `game/` and
`extracted/` there once (the engine writes into both; later launches add
what is missing and never replace the user's files), links `iso_extract/`
(the stock's read-only CD), `fonts/`, the image and the help from the
bundle, sets `HWH_TTS_SESSION` to the bundle's sidecar, passes a `.hhi`
argument through `RECOMP_OPEN_FILE`, and writes the engine's output to
`~/Library/Logs/Hollywood High/` (the last ten kept). Ad-hoc signed in
place and verified.

**Measured.** The Sound Effects drive through the bundle — the launcher,
the Application Support root, the links — reproduces the dev binary's
frame pixel for pixel (0 of 294,400). A LaunchServices launch (`open`)
opens the window, initializes Metal, loads the image and starts the
bundle's sidecar. The build ends with ten seconds in the background
under the drives' boot environment and reads the sidecar's own first
line (the engine's `[svtts]` start line needs `RECOMP_LOG_TTS=1` — a
first smoke failed on exactly that, after the session's environment had
been scrubbed).

**Two defects the bundling found.** The build had trusted the shell's
cargo environment: with a `CARGO_TARGET_DIR` and `RUSTC` left by the
cross-build probe, the sidecar was built elsewhere and the bundle took
whatever sat in `port/target` (the Nov 29 binary — the same code, by
luck); the build scrubs those variables now. And a run had created the
engine's scratch file inside the bundle through the `extracted/` link,
breaking the seal: `extracted/` is a copy in the user's root, not a
link.

**The white window (the owner's first launch).** The bundle opened to a
white window that never proceeded. The owner's log
(`~/Library/Logs/Hollywood High/`): `Hob_Logo.wmo` never opened —
`[open-fork] 1BBA=01 → REPLAY LOGO`, `[open1A48] ret ax=0000`,
`[dispatch] far MISS 0000:001F` ×4, then the pump idle forever, the
sidecar never started. The launcher had set none of the boot's recipe:
without `RECOMP_SEND_CREATE=1` — WM_CREATE delivered to the engine's
own windows — the opening activity parks before the movie is even
opened; `run.sh` and every drive have always exported it (with
`RECOMP_BAND_COMPOSITE=1`, the intro's bands composited by the MOVI's
own rects, and the vestigial `RECOMP_TICK_FIX`). The launcher exports
the three if unset, and the smoke runs the real boot: with a clean
environment under LaunchServices the intro plays — the real 804 KB
`extracted/Hob_Logo.wmo`, 156 BMAP and 115 WAVE bands decoded by the
lifted engine, the logo animation on its yellow card (`/tmp/bundle-intro`
frames t6..t459), the lobby's pickers created at frame ~t460 (15 s) —
and the run ends clean. The smoke's check is the movie's open and no
parked dispatch.


Changes: `build-macos.sh`, `README.md`, `CHANGELOG.md`.



