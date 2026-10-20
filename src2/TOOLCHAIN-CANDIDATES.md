# TOOLCHAIN-CANDIDATES — Phase 1 scout: Borland C++ 4.x archives

Research date: 2026-10-19. Read-only web research; no archives downloaded.
Every URL verified reachable this session (archive.org metadata + file listings
pulled live; winworldpc pages read live).

## TL;DR recommendation

**First candidate: Internet Archive `borland-c-4-5` — Borland C++ 4.52 (English),
280 MB ISO, MD5-published, single clean file.**
https://archive.org/details/borland-c-4-5
File: `https://archive.org/download/borland-c-4-5/Borland_C++_4-5.iso`
MD5 (from the item's own `Borland_C++_4-5.md5`, generated with IsoBuster):
`3e320c61d9fb8c1222e7ec1117258f78` (archive.org file-hash metadata agrees: `3e320c61d9fb…`).

Why 4.52 first:
1. Cleanest, most-verified artifact of any candidate (English retail CD ISO,
   self-published MD5, 419 downloads, torrent available at
   `https://archive.org/download/borland-c-4-5/borland-c-4-5_archive.torrent`).
2. Full DOS command-line toolchain is part of the standard set: BCC, TLINK,
   TASM, IMPLIB, BRCC, MAKE + RTL LIBs + Win16 INCLUDE tree. The 4.52 README/INSTALL
   (browsable in the item, `README.TXT`, `INSTALL.TXT`) documents the "DOS
   command-line configuration (DOS only): 25mb" component — i.e. a pure-DOS
   install exists on this CD.
3. Caveat to manage expectations (answer (a) below): the targets' NE headers
   encode linker major **7.1**, which per the version table below points at the
   **BC++ 5.0/5.02-era TLINK** (7.1.32.2), not the 4.x-era 7.0 (header 6.1).
   4.52 is still the right first try because its RTL is the documented baseline
   of the 4.x line and the RTL byte-match gate is the arbiter; the 5.x candidates
   (`BorlandC5.02`, `BorlandC5.01`) are the natural next stop and are also on
   archive.org. If 4.52's RTL matches ≥95%, the 7.1 header can be explained by a
   later TLINK used for final linking; if it fails, 5.02 is queued.

**Runner-up / parallel candidate: WinWorld 4.02 floppy set** (the exact 4.0x
point release — see (a)) at
https://winworldpc.com/download/474bc3bb-c39d-18c3-9a11-c3a4e284a2ef (30.43 MB .7z).
WinWorld downloads usually require an account; the archive.org items do not.

---

## (a) Which Borland version shipped TLINK 7.1?

Primary source: VOGONS forum table of every known Borland TLINK build, product
association, and the **header byte the linker stamps into output EXEs/DLLs**
("TLink-Version in Header"):
https://www.vogons.org/viewtopic.php?t=110504 (post by user "llm", 2026-03-16)

| TLINK build | date | products it shipped with | TLink-Version **in output header** | TDS-version in header |
|---|---|---|---|---|
| 4.0 | 23.4.1991 | BC++ 2.0 | 3.0 | 3.0 |
| 5.0 | 11.11.1991 | BC++ 3.0 | 5.0 | 3.10 |
| 5.1 | 10.6.1992 | BC++ 3.1 | 5.0 | 3.10 |
| 6.00 | 2.12.1993 | TASM 4.0, **BC++ 4.0** | 5.0 | 4.1 |
| 7.0a | 17.11.1994 | **BC++ 4.5 / 4.52** (identical except 1 byte) | **6.1** | 4.1 |
| **7.1.30.1** | 21.2.1996 | **Turbo Assembler 5.0** (+ Turbo Debugger 5.0) | **7.1** | 4.3 |
| **7.1.32.2** | 6.5.1997 | **BC++ 5.0 / 5.02** (+ Turbo Debugger 5.0) | **7.1** | 4.3 |

So strictly: **TLINK 7.1.30.1 (Feb 1996) shipped with Turbo Assembler 5.0, and
TLINK 7.1.32.2 (May 1997) shipped with Borland C++ 5.0 / 5.02.** The 4.0/4.02/4.5/4.52
products shipped TLINK 6.00/7.0, which stamps a *6.1* header value.

**Ground truth on our targets** (verified directly from the shipped binaries this
session, NE header offset 4, little-endian uint16):

- `iso_extract/HH16.EXE` → `4E 45 07 01 …` → linker version field = **7.1**
- `iso_extract/UNLOCK.EXE` → `4E 45 07 01 …` → **7.1**
- `iso_extract/MAIN16.DLL` → `4E 45 07 01 …` → **7.1**

Implication for the plan's "4.0x–4.5x era" framing: the *header byte* alone does
NOT pin a 4.x compiler — it is consistent with a **1996–1997 final link** (TASM 5.0's
or BC++ 5.02's TLINK). A 1996 game final-linked with a newer TLINK while being
written for the 4.x toolchain is entirely normal (TLINK is backward-compatible
with older BCC objects). The Phase-1 gate (RTL byte-match of the seg-1000 band)
is exactly what disambiguates this: BCC 4.52 RTL first; if mismatched,
BC++ 5.02 (`BorlandC5.02`, 36,557 downloads on archive.org — see table) next.
Note the TDS version (header bytes 41–44 / appended BCD per the same table) is a
second discriminator we should read once `ne_cmp.py` exists: 4.1 (TDS 4.0x/4.1,
1994–96 era) vs 4.3 (1997).

Corroborating secondary source for the 4.x-era TLINK chapter (BC++ 3.1 tools
manual, TLINK 5.x):
http://bitsavers.informatik.uni-stuttgart.de/pdf/borland/borland_C%2B%2B/Borland_C%2B%2B_Version_3.1_Tools_and_Utilities_1992.pdf
(BC++ 4.0 Users Guide, Oct 1993, PDF:
https://bitsavers.trailing-edge.com/pdf/borland/borland_C%2B%2B/Borland_C%2B%2B_Version_4.0_Users_Guide_Oct93.pdf)

## (b) Windows 3.1 import libraries

1. **Bundled:** every 4.x distribution ships the standard 16-bit import libs in
   `INCLUDE\WIN\` (KERNEL.LIB, USER.LIB, GDI.LIB, WINMM.LIB, MMSYSTEM.LIB, …),
   plus the compiler's own RTL libs. The BC++ 4.52 README explicitly covers
   "upgrading of header files and import libraries" and the whole toolchain
   doc set.
2. **Generate missing ones:** `IMPLIB.EXE` ships in the DOS command-line set of
   all 4.x CDs (the 4.52 README documents `IMPLIB /o` for 16-bit import libs
   `IMPLIB kernel.dll …` inside the VM against the **actual Win 3.1 DLLs from
   our QEMU image** — that's the period-correct import table our targets
   reference (KERNEL32/USER32/GDI32 names are Win32s aliases; the 16-bit
   NEs import from KERNEL/USER/GDI by ordinal/name exactly as the Win 3.1
   DLLs export them).
3. If a needed module (e.g. SVTTS) is absent from the CD's INCLUDE tree: same
   IMPLIB path against the real DLL in the VM; worst case hand-build the LIB
   stub (a LIB is just an archive of import-table OBJS — `LIB /?` shows format).

## (c) Recommended first candidate — see TL;DR: archive.org `borland-c-4-5`
(BC++ 4.52 English ISO). Then 4.02 (WinWorld floppy .7z) and BC++ 5.02
(archive.org `BorlandC5.02`) as the RTL-gate fallbacks.

---

## Candidate table

All "size" figures from live archive.org metadata / WinWorld pages, 2026-10-19.
"Header" = what the version's TLINK stamps (see table in (a)) — useful for
rejecting a candidate at a glance after our first link.

### Tier 1 — primary targets

**Borland C++ 4.52 (English, retail CD ISO)** ★ RECOMMENDED FIRST
- URL (item): https://archive.org/details/borland-c-4-5
- Direct file: https://archive.org/download/borland-c-4-5/Borland_C++_4-5.iso — 281.0 MB
- MD5: `3e320c61d9fb8c1222e7ec1117258f78` (item's own `.md5` file, IsoBuster 3.9)
- Contains: full 4.52 distro — BCC.EXE (16-bit DOS-protected-mode host), TLINK.EXE
  7.0 (header 6.1), TASM, IMPLIB, BRCC, MAKE, Turbo Debugger/Profiler, OWL 2.52,
  RTL LIBs (all models), Win16 headers + import libs in INCLUDE\WIN, Win32 tools,
  docs. 25 MB pure-DOS command-line component available.
- DOS behavior: **command-line tools (BCC/TLINK/TASM/IMPLIB/BRCC/MAKE) are 16-bit
  DOS-hosted** — the INSTALL.TXT states the command-line tools *run* on a bare
  DOS box (only the *installer* needs Windows 3.1). So we either (a) install
  under FreeDOS/Win3.1 in the VM then use it from DOS, or (b) extract the tool
  set and run it straight from a DOS prompt. QEMU+FreeDOS: fine. DOSBox-x: fine.
- Known-good: item README confirms "BORLAND C++ 4.52"; 419 downloads; torrent present.

**Borland C++ 4.52 (German, CD ISO — contains BOTH 4.50 and 4.52 images)**
- URL: https://archive.org/details/borland-cpp-4.5.2-german
- Files: `Borland C++ 4.5.0 german.iso` (444 MB) + `Borland C++ 4.5.2 german.iso` (512 MB)
  — direct: https://archive.org/download/borland-cpp-4.5.2-german/Borland%20C%2B%2B%204.5.2%20german.iso
  MD5 (archive.org metadata): 4.5.0 iso `9f40b5942954c6b3a256482dd30bd980`; 4.5.2 iso `a9e40687ca46c6ba2a99ffe45a99d042`
- Use only if the English 4.52 ISO turns out to be a bad rip: same tools, German docs.

**Borland C++ 4.0 (English, CD — raw mode1 image)**
- URL: https://archive.org/details/borland-c-4.0-for-dos-windows-and-windows-nt-1994
- Direct: https://archive.org/download/borland-c-4.0-for-dos-windows-and-windows-nt-1994/Borland%20-%20C%2B%2B%204.0%20for%20DOS%20Windows%20and%20Windows%20NT%20(1994).bin — 187.5 MB
  (CUE: `FILE … BINARY`, MODE1/2352; verify with `cdparanoia`/`isoinfo` after download)
- MD5 of .bin (archive.org file-hash metadata): `e3eb2f08e621f840eb81585a0e860d31`
- Contains: 4.0 full distro (BCC, TLINK 6.00 → header 5.0, TASM 4.x, IMPLIB, BRCC,
  RTL, Win16 libs, IDE). Note: 4.0 "drops the DOS IDE" (per WinWorld) — the
  *IDE* is Win3.1-only, the command-line tools remain DOS-hosted as in all 4.x.

**Borland C++ 4.5 (English, 2-CD set, raw images)**
- URL: https://archive.org/details/borland-C-plus-for-dos-windows-win32-1994
- Direct: https://archive.org/download/borland-C-plus-for-dos-windows-win32-1994/1_BORLANDC_45.iso — 224 MB
  MD5 of .iso (archive.org metadata): `b92ed21e56a37508c7752b365db40bfb`
  (second disc is booklets/docs; only one .iso present)
- Use as the "4.5 vs 4.52 RTL" comparison point (4.52 is 4.5 + the Win95/OWL2.52
  update; the RTL is essentially identical — expect both to match or both to fail).

**Borland C++ 4.5 (1994), 28 floppies, raw captures (kryoflux + IMA)**
- URL: https://archive.org/details/borland-c-4.5-kfx
- Direct (the usable one): https://archive.org/download/borland-c-4.5-kfx/Borland%20C%2B%2B%204.5%20(1994)%20%5B1440k%5D%5BIMA%5D%5B!%5D.zip — 37 MB (28 × 1.44 MB IMA images)
- (The 722 MB `[kfx]` zip is raw flux; skip.)
- Floppy images must be assembled (e.g. raw2ima/`imdisk` or a DOSBox floppies dir)
  — more work than the ISOs; keep as rip-recovery fallback.

### Tier 2 — exact 4.0x point releases (WinWorld, usually account-gated)

WinWorld product page: https://winworldpc.com/product/borland-c/40
Download UUIDs read from that page (WinWorld serves the file at
`/download/<uuid>/<name>`; names are the page's `.7z` names):

- **BC++ 4.0 (12-2-1993), floppy set** — 35.07 MB
  https://winworldpc.com/download/edc19444-2a19-11eb-a665-0200008a0da4
  → file `Borland CPP 4.0 (3.5-1.44mb).7z`
- **BC++ 4.0 (2-15-1994) = 4.02 point release, floppy set** — 30.43 MB ★ exact 4.0x candidate
  https://winworldpc.com/download/474bc3bb-c39d-18c3-9a11-c3a4e284a2ef
  → file `Borland C++ 4.0 (3.5).7z`
- **BC++ 4.0 CD** — 77.94 MB
  https://winworldpc.com/download/445f58c3-ba4f-6c11-c3a5-c28fc2a3c388 → `Borland C++ 4.0 (CD).7z`
- **BC++ 4.5 floppies** — 38.85 MB
  https://winworldpc.com/download/506c0ac3-803e-0311-c3a6-e280947e5254 → `Borland CPP 4.5 (3.5-1.44mb).7z`
- **BC++ 4.5 CD** — 88.31 MB
  https://winworldpc.com/download/c2a44ac3-a459-4f66-11c3-a5c28fc2a3ef → `Borland C++ 4.5 (CD).7z`
- **BC++ 4.52 CD** — 99.04 MB
  https://winworldpc.com/download/45c2b512-c382-18c3-9a11-c3a4e284a2ef → `Borland C++ 4.52.7z`

Mirror: vetusware.com (same operator family as WinWorld; free account, .rar parts):
- BC++ 4.0: https://vetusware.com/download/Borland%20C%2B%2B%204.0/?id=12906
- BC++ 4.5 (CD, 17421 files): https://vetusware.com/download/Borland%20C%2B%2B%204.5/?id=12954
- (No vetusware 4.02 entry found — 4.02 lives on WinWorld as the 2-15-1994 set,
  corroborated by emsps.com/oldtools/borcv.htm which documents the 4.02 retail CD:
  © 1993, jewel-case part # BCP1240WW23684, "Version 4.02", CD face BOR 6267.)

Sketchy-mirror note: `old-dos.ru` (Tinelix) lists "Borland C++ 4.0 (CD),
4.02…4.53" as a CD release (http://old-dos.ru/games/file_938.html) — usable only
if WinWorld fails; no checksums published anywhere for 4.02 (none of the 4.x
candidates publish an upstream MD5; the 4.52 archive.org item does).

### Tier 3 — fallbacks (older, TLINK 5.1 / header 5.0 — will FAIL the header
check immediately; included because PLAN.md named them)

**BC++ 3.1 (1992, DOS + Win, 14.3 MB zip)**
- URL: https://archive.org/details/bcpp31
- Direct: https://archive.org/download/bcpp31/BCPP31.ZIP — 14.3 MB
- Also: https://archive.org/details/borland-cpp-3.1-with-disk-images-preinstalled-user-guide-programmers-guide
  and https://archive.org/details/borland-cpp-3.1-installer
- Contains: BCC 3.1, TLINK 5.1 (header 5.0), TASM 3.x, IMPLIB, BRCC, RTL, Win16
  libs. Pure DOS-hosted IDE + tools — runs fine in QEMU/DOSBox-x.
- Verdict: header byte alone rules it out; keep only if 4.x RTLs all fail.

**Turbo C++ 3.0 (1992) — same TLINK 5.1 generation**
- https://archive.org/details/turbo-c-v-3.0-borland-1992 (7.6 MB)
- https://archive.org/details/tcc_20210425 (9595 downloads; full CD)
- https://archive.org/details/tc_20240418
- WinWorld: https://winworldpc.com/product/turbo-c/3x
- TC++ 4.5 (1994, Win-only IDE, DOS command-line tools) — the "TC++ era" 4.x:
  WinWorld https://winworldpc.com/product/turbo-c/45-win ; archive.org
  `borland-software-archive` contains `Borland Turbo C++ 4.5 for Windows.7z`
  (25 MB) at https://archive.org/details/borland-software-archive .
  TC++ 4.5's BCC/TLINK is the 4.5 toolchain (scaled product, same engine) —
  legitimate if the full 4.5 ISO fails.

**BC++ 5.02 (1997 — the TLINK-7.1.32.2 source; queued RTL-gate fallback)**
- https://archive.org/details/BorlandC5.02 (36,557 downloads)
- https://archive.org/details/BorlandC5.01 (64 downloads)
- BC++ 5.0: https://archive.org/details/borland-c5
- 5.x is a Win32-hosted IDE, but BCC/TLINK/IMPLIB/TASM remain 16-bit DOS-
  protected-mode tools that run from a DOS prompt (same story as 4.x).

### Not candidates (checked and rejected)

- `borland-c-4-se` (https://archive.org/details/borland-c-4-se) — the "Borland C++
  4 Special Edition" book floppy: example sources only (CH1/…CH19/ .C/.CPP), no
  compiler.
- `borland-c-c-4.5-dos-windows-and-win-32-cd-bcwin` — metadata resolves to 0 files (broken/empty item).
- `borland-c-4.5` (no dash) — 0 files. The real item is `borland-c-4-5`.
- `borland-turbo-c-pascal-assembler-debugger-turbo-debugger`,
  `borland-turbo-c-plus-plus` (1990), `bcpp31` etc. — pre-4.x, listed only as fallbacks.

---

## DOS-compatibility summary (QEMU+FreeDOS / DOSBox-x on arm64)

- BCC, TLINK, TASM, IMPLIB, BRCC, MAKE, TLB: **16-bit DOS-hosted** in all 4.x
  (and 3.1/5.x) — plain-DOS OK. 4.52's INSTALL.TXT (in the item): "it is possible
  to *run* the command line tools on a machine which does not have Windows
  installed" (only the SETUP.EXE installer requires Win 3.1).
- Windows-hosted-only pieces (irrelevant to our pipeline): the IDE (BCW), Turbo
  Debugger *for Windows*, OWL's Windows-only help, the Win32 (32-bit) compiler
  tools (BCC32/TLINK32 — not to be confused with TLINK.EXE).
- FreeDOS note: BC++ 4.x runs under FreeDOS 1.2+; if the installer is ever needed,
  run it inside a Win 3.1 guest (QEMU) and then use the tools from a DOS prompt.
- Expected first-run checklist: `PATH` + `BCPP` env, confirm `TLINK /?` prints
  "Turbo Link Version 7.00", then the RTL byte-match gate per PLAN.md Phase 1.

## Source list (all verified 2026-10-19)

1. https://archive.org/details/borland-c-4-5 (+ /download/borland-c-4-5/README.TXT, INSTALL.TXT, Borland_C++_4-5.md5)
2. https://archive.org/details/borland-c-4.0-for-dos-windows-and-windows-nt-1994
3. https://archive.org/details/borland-C-plus-for-dos-windows-win32-1994
4. https://archive.org/details/borland-c-4.5-kfx
5. https://archive.org/details/borland-cpp-4.5.2-german
6. https://archive.org/details/bcpp31
7. https://archive.org/details/turbo-c-v-3.0-borland-1992 ; /details/tcc_20210425 ; /details/tc_20240418
8. https://archive.org/details/borland-software-archive
9. https://archive.org/details/BorlandC5.02 ; /details/BorlandC5.01 ; /details/borland-c5
10. https://winworldpc.com/product/borland-c/40 (download UUIDs inline)
11. https://vetusware.com/download/Borland%20C%2B%2B%204.0/?id=12906 ; …/4.5/?id=12954
12. https://www.vogons.org/viewtopic.php?t=110504 (TLINK build ↔ product ↔ header-byte table)
13. http://www.emsps.com/oldtools/borcv.htm (4.02 retail CD documentation)
14. http://old-dos.ru/games/file_938.html (sketchy mirror note)
15. bitsavers 3.1 Tools & Utilities / 4.0 Users Guide PDFs (TLINK chapters, corroboration)
16. Local ground truth: NE header bytes of iso_extract/{HH16.EXE,UNLOCK.EXE,MAIN16.DLL} = `4E 45 07 01` (linker ver 7.1)
