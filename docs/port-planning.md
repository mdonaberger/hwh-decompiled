# Port planning — Windows and Linux builds from macOS

_2026-12-01. The probe and its record: `PLAN.md`, "2026-12-01, night:
cross-building from macOS" (commit `63ad757b`). Everything below was
measured on this Mac (Apple Silicon, macOS 26.6.2) unless marked
`[INFERENCE]`._

## The short answer

**The toolchains: yes.** Windows x86_64 cross-compiles with the
mingw-w64 already installed by Homebrew; Linux (x86_64 and aarch64) with
one zig tarball under `/tmp`; the Rust sidecar with a rustup home under
`/tmp`. Nothing is installed, nothing lands outside `/tmp/xbuild` and the
output directory, and `rm -rf /tmp/xbuild` undoes all of it (macOS also
clears `/tmp` on reboot).

**The builds: not yet.** The program's window, presenter, audio devices,
TrueType text path and jump assembly are Mac-only code (AppKit, Metal,
AudioQueue, CoreText, arm64 assembly). About 85% of the HAL is portable
C that already compiles for both targets; the other 15% is a bounded
porting job, sized in §3.

## 1. The probe

The 120 translation units of the program (the 102 lifted sources in
`work/recomp/src/`, `recomp/game.c`, `recomp/hal/*.c`, `recomp/app/main.c`,
`recomp/app/splash.c`), compiled but not linked, per target:

| target | toolchain | compiled | what fails |
|---|---|---|---|
| x86_64 Windows | Apple clang `-target x86_64-w64-mingw32` over the installed mingw-w64 headers | 112 of 120 | `dlfcn.h` (cpu_platform, missing_stubs, nonlocal_jump), `poll.h` (svtts), AudioQueue (mmsystem, svtts), CoreText (font_mac), zlib (splash), `mkdir(path, mode)` (kernel16); nonlocal_jump's arm64 assembly |
| x86_64 Linux, glibc | zig 0.17.1 (`/tmp/xbuild/zig`, caches in `/tmp/xbuild/zig-cache`) | 113 of 120; 115 with `-D_GNU_SOURCE` | AudioQueue (mmsystem, svtts), CoreText (font_mac), zlib (splash), nonlocal_jump's arm64 assembly |
| aarch64 Linux, glibc | the same zig | 113 of 120; 116 with `-D_GNU_SOURCE` | AudioQueue (2), CoreText, zlib — the arm64 assembly compiles as it is |

The sidecar (`port/crates/hwh-tts`, std-only Rust) builds for all three
targets in seconds: four `PE32+` executables for
`x86_64-pc-windows-gnu`, four ELF executables for each Linux target.

Two facts the probe fixed:

- The lifted sources carry 11,212 `__attribute__((musttail))` uses — they
  need Clang. mingw's GCC 16 is the linker; Apple clang or zig cc does
  the compiling.
- `~/.cargo/bin/cargo` picked up Homebrew's `rustc` (first on `PATH`),
  which has no Windows target; `RUSTC` must name rustup's.

## 2. The toolchains, under /tmp

All commands from the repo root. One-time set-up after `/tmp` is cleared.

### 2.1 Windows x86_64 — nothing to install

Homebrew's `mingw-w64` (`/opt/homebrew/opt/mingw-w64/toolchain-x86_64`)
carries the headers and import libraries: Win32 GDI/USER, comdlg32,
comctl32, winmm, dbghelp. Compile with Apple clang, link with mingw's
GCC:

```bash
MGW=/opt/homebrew/opt/mingw-w64/toolchain-x86_64
PC=../pcrecomp
CFLAGS="-std=gnu17 -fgnu89-inline -O2 -w -DRECOMP_IRQ -DRECOMP_WATCH_SP -DRECOMP_WATCH_MEM \
  -target x86_64-w64-mingw32 --sysroot=$MGW -I$MGW/x86_64-w64-mingw32/include \
  -Iwork/recomp/runtime -I$PC/runtime/win16 -I$PC/runtime/win16/host"
clang -c $CFLAGS <src.c> -o /tmp/xbuild/w64/<src>.o
x86_64-w64-mingw32-gcc -o /tmp/xbuild/out/hwh16.exe /tmp/xbuild/w64/*.o \
  -mwindows -Wl,--stack,0x20000000 -lgdi32 -luser32 -lcomdlg32 -lcomctl32 -lwinmm -ldbghelp
```

(`-mwindows` for a GUI-subsystem executable, `--stack,0x20000000` for the
512 MB main stack the port links with on macOS.) If mingw-w64 were not
installed, `zig cc -target x86_64-windows-gnu` is the /tmp-only
alternative — zig bundles the mingw-w64 headers and libraries.

### 2.2 Linux x86_64 and aarch64 — one tarball

```bash
mkdir -p /tmp/xbuild/zig-dl && cd /tmp/xbuild/zig-dl
URL=$(curl -sS https://ziglang.org/download/index.json \
  | python3 -c "import json,sys; print(json.load(sys.stdin)['0.17.1']['aarch64-macos']['tarball'])")
curl -sS -L -o zig.tar.xz "$URL" && tar -xJf zig.tar.xz
mv zig-aarch64-macos-0.17.1 /tmp/xbuild/zig
export ZIG_GLOBAL_CACHE_DIR=/tmp/xbuild/zig-cache ZIG_LOCAL_CACHE_DIR=/tmp/xbuild/zig-cache
/tmp/xbuild/zig/zig version
# the program's units (glibc is zig's own; zlib and FreeType are built from their tarballs below)
for T in x86_64-linux-gnu aarch64-linux-gnu; do
  /tmp/xbuild/zig/zig cc -c -std=gnu17 -fgnu89-inline -O2 -w -D_GNU_SOURCE \
    -DRECOMP_IRQ -DRECOMP_WATCH_SP -DRECOMP_WATCH_MEM -target $T \
    -Iwork/recomp/runtime -I../pcrecomp/runtime/win16 -I../pcrecomp/runtime/win16/host \
    <src.c> -o /tmp/xbuild/$T/<src>.o
done
/tmp/xbuild/zig/zig cc -target $T -o /tmp/xbuild/out/hwh16 /tmp/xbuild/$T/*.o /tmp/xbuild/zlib-$T/libz.a -lpthread -ldl
```

zlib (the splash's one `uncompress` call) is not in zig's glibc nor in
mingw-w64; it builds from its tarball for either target, in `/tmp`:

```bash
mkdir -p /tmp/xbuild/zlib-src && cd /tmp/xbuild/zlib-src
curl -sS -L -o zlib.tar.gz https://github.com/madler/zlib/releases/download/v1.3.1/zlib-1.3.1.tar.gz && tar -xzf zlib.tar.gz
cd zlib-1.3.1 && for T in x86_64-linux-gnu aarch64-linux-gnu; do mkdir -p /tmp/xbuild/zlib-$T   # verified: 15 objects each
  for f in *.c; do /tmp/xbuild/zig/zig cc -target $T -O2 -D_GNU_SOURCE -c $f -o /tmp/xbuild/zlib-$T/${f%.c}.o; done
  /tmp/xbuild/zig/zig ar rcs /tmp/xbuild/zlib-$T/libz.a /tmp/xbuild/zlib-$T/*.o; done
mkdir -p /tmp/xbuild/zlib-win64 && for f in *.c; do                                                    # verified: 15 objects
  clang -target x86_64-w64-mingw32 --sysroot=$MGW -I$MGW/x86_64-w64-mingw32/include -O2 -c $f -o /tmp/xbuild/zlib-win64/${f%.c}.o; done
x86_64-w64-mingw32-gcc-ar rcs /tmp/xbuild/zlib-win64/libz.a /tmp/xbuild/zlib-win64/*.o
```

With zlib in place `recomp/app/splash.c` compiles for all three targets
(it needed `#include <stdint.h>`, which macOS's headers had supplied
indirectly; added). With zlib and `-D_GNU_SOURCE` the program's units
then compile 113 of 120 for x86_64 Windows, 116 of 120 for x86_64 Linux
and 117 of 120 for aarch64 Linux; what is left is §3's surface.

### 2.3 The sidecar (Rust)

Windows, with rustup's installed target and the mingw linker:

```bash
cd port
RUSTC=$HOME/.cargo/bin/rustc CARGO_TARGET_DIR=/tmp/xbuild/cargo-target \
  CARGO_TARGET_X86_64_PC_WINDOWS_GNU_LINKER=x86_64-w64-mingw32-gcc \
  ~/.cargo/bin/cargo build --release --target x86_64-pc-windows-gnu -p hwh-tts --bins
```

Linux, with a rustup home under `/tmp` (782 MB, minimal profile, both
targets) and zig as the linker:

```bash
export RUSTUP_HOME=/tmp/xbuild/rustup CARGO_HOME=/tmp/xbuild/cargo-home
~/.cargo/bin/rustup toolchain install stable --profile minimal --no-self-update \
  --target aarch64-unknown-linux-gnu --target x86_64-unknown-linux-gnu
TC=/tmp/xbuild/rustup/toolchains/stable-aarch64-apple-darwin/bin

# zig's driver refuses the -Wl,--fix-cortex-a53-843419 Rust passes for aarch64: the wrapper drops it
for T in aarch64-linux-gnu x86_64-linux-gnu; do
  printf '#!/bin/sh\nargs=""; for a in "$@"; do case "$a" in *fix-cortex-a53-843419) ;; *) args="$args $a";; esac; done\nexec /tmp/xbuild/zig/zig cc -target %s $args\n' $T > /tmp/xbuild/zig-cc-$T
  chmod +x /tmp/xbuild/zig-cc-$T
done

cd port
export RUSTC=$TC/rustc CARGO_TARGET_DIR=/tmp/xbuild/cargo-target \
  CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_LINKER=/tmp/xbuild/zig-cc-aarch64-linux-gnu \
  CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/tmp/xbuild/zig-cc-x86_64-linux-gnu
$TC/cargo build --release --target aarch64-unknown-linux-gnu -p hwh-tts --bins
$TC/cargo build --release --target x86_64-unknown-linux-gnu   -p hwh-tts --bins
```

### 2.4 What sits in /tmp, and how it goes away

```
/tmp/xbuild/zig            zig 0.17.1 (422 MB)        /tmp/xbuild/rustup        the Linux-target toolchain home (782 MB)
/tmp/xbuild/zig-cache      zig's libc builds (1.4 GB)  /tmp/xbuild/cargo-target  every sidecar build (56 MB)
/tmp/xbuild/{w64,x86_64-linux-gnu,aarch64-linux-gnu}   the program's objects
/tmp/xbuild/cargo-home     the /tmp cargo home
```

`rm -rf /tmp/xbuild` removes all of it. `/tmp` is also cleared on reboot.
A build script for the repo (`tools/xbuild.sh`, with `OUT=` defaulting
to `/tmp/xbuild/out`) is the first deliverable of the port proper.

## 3. What is Mac-only

Measured from the sources (`recomp/hal/*.c`, `recomp/app/*`,
`recomp/present/*`).

| piece | where | size | Mac API | what replaces it |
|---|---|---|---|---|
| the shell | `recomp/app/app_shell.mm` | 1,138 lines | AppKit | the 26 functions of `app_shell.h`: `hwh_app_open_window`, `hwh_app_pump`, `hwh_app_view`, `hwh_write_png`, `hwh_input_{mouse,wheel,text,key,caret_rect,click}`, `hwh_app_set_cursor`, `hwh_app_beep`, `hwh_app_message_box`, `hwh_app_dialog_{begin,run,end,set_text,edit}`, `hwh_app_set_menu`, `hwh_menu_{pick,will_open,apply_state}`, `hwh_app_file_dialog`, `hwh_app_open_url`, `hwh_app_print_dialog`, `hwh_app_print_pages` |
| the presenter | `recomp/present/metal_present.mm` | 210 lines | Metal | the 640×460 indexed frame to the window (`g_idx`, `g_pal`) |
| the two wave devices | `recomp/hal/mmsystem_mac.c` (13 uses), `recomp/hal/svtts_mac.c` (17) | ~30 call sites | AudioQueue | the game's SFX device and the voice device |
| the sidecar's launch and pipe | `recomp/hal/svtts_mac.c` | pipe, fork, waitpid, poll | POSIX | Windows only: `CreateProcess`, anonymous pipes, `WaitForSingleObject` |
| the TrueType path | `recomp/hal/font_mac.c` | 26 uses, `open_system`, `open_file`, `size_for_cell`, the draw | CoreText, CoreGraphics | the Script page's Times face; the chrome's bitmap faces (GVB1) are portable data already |
| the jump assembly | `recomp/hal/nonlocal_jump.c` | 2 naked functions | arm64 (AAPCS64) | an x86_64 twin for the x86_64 targets (callee-saved registers, both ABIs); aarch64 Linux keeps it as is |
| shims | `cpu_platform.c`, `missing_stubs.c`, `nonlocal_jump.c` (`dladdr`), `kernel16_mac.c` (`mkdir`) | 4 lines of call | `dlfcn.h`, POSIX | Windows: `dbghelp` for the census' symbol names, `_mkdir`; Linux: `-D_GNU_SOURCE` |
| zlib | `recomp/app/splash.c` | one `uncompress` call | — | built from its source tarball into `/tmp/xbuild/zlib-<target>` for each target (§2.2) |

Everything else in the HAL — `controls_mac.c` (2,710), `gdi16_mac.c`
(2,549), `user16_mac.c` (2,399), `kernel16_mac.c` (1,560),
`mmsystem_mac.c`'s logic, `input_mac.c`, `menu_mac.c`, `dialog_mac.c`,
`filedlg_mac.c`, `ne_res_mac.c`, `dialog_bands.h` — is libc C that
compiled for both targets in the probe.

Also Mac-bound, to carry over: the link flags (the 512 MB main stack),
the `-fgnu89-inline` lifted-code contract, the sidecar's path
(`HWH_TTS_SESSION`, default beside the binary), the game directory
(`HWH_GAME_DIR`), and the `RECOMP_*` harness variables — all portable
environment.

## 4. The plan

### 4.1 Windows (x86_64) — the original's own APIs, nothing to install

The lifted program is a Win16 program; its HAL already speaks Win16's
GDI/USER shapes. On Windows the host layer is the nearest thing to the
original running on its own OS.

| piece | implementation | mingw-w64 has it |
|---|---|---|
| shell | `app_shell_win.c`: `WinMain`, one window class, the message loop pumping the engine's own loop as `app_shell.mm` does; `WM_KEY*`/`WM_MOUSE*`/`WM_MOUSEWHEEL` → `hwh_input_*`; native menus via `CreateMenu`/`TrackPopupMenu` with `WM_INITMENU`/`WM_INITMENUPOPUP`/`WM_COMMAND`; the dialog panels as real Win32 dialogs or owner-drawn popups; `MessageBox`; cursors `LoadCursor`/`SetCursor` (the engine's own `dragCursor`, `rotateCursor` from HH16.EXE's RT_CURSOR); `GetOpenFileName`; `ShellExecute` for the help; `PrintDlg`/`StartDoc` for the print panels | user32, gdi32, comdlg32, comctl32, shell32 |
| presenter | a DIB section, `SetDIBitsToDevice`/`StretchDIBits`; DPI awareness by manifest, integer scaling | gdi32 |
| audio | `waveOutOpen`/`waveOutWrite` (the API the original called) for both devices | winmm |
| TrueType text | `CreateFont` with the Times face, `GetGlyphOutline` to a DIB, or `DrawText` to a memory DC | gdi32 |
| jump assembly | `nonlocal_jump_x64.asm`: save/restore rbx, rbp, r12–r15, rdi, rsi (the Windows x64 callee-saved set), sp and the return address | — |
| census symbols | `SymFromAddr` (dbghelp) in place of `dladdr` | dbghelp |

Phases: (1) `tools/xbuild.sh` + the shims + the x64 jump assembly, so the
neutral core links into a headless `hwh16.exe`; (2) the presenter and the
shell's window/pump/input, the lobby drawn; (3) audio, the sidecar's
launch, the Times path; (4) menus, dialogs, cursors, file and print
panels; (5) the gates (§5).

**Running it needs a Windows machine or VM** — macOS has no Wine here
(`brew install --cask wine-stable` is a system install; a /tmp Wine is
not practical `[INFERENCE]`). Windows 11 on ARM runs the x86_64 build
under emulation; an `aarch64-windows-msvc` build would keep the arm64
assembly but is not a target the toolchains above cover.

### 4.2 Linux (x86_64 and aarch64) — X11 and ALSA loaded at run time

| piece | implementation | build-time need |
|---|---|---|
| shell | `app_shell_x11.c`: `XOpenDisplay`, one window, `XNextEvent` pumped as on the Mac; `XLookupString`/keysyms → `hwh_input_*`; button press/motion/release and `XQueryPointer`; menus and dialog panels as override-redirect windows drawn from the frame; cursors from `XCreatePixmapCursor`; the message box a popup; the file dialog a panel of the port's own (as `filedlg_mac.c`'s state machine already is); `xdg-open` for the help; print: CUPS `lp`/`lpr` of PNG pages `[INFERENCE]` | none — `dlopen("libX11.so.6")`, `dlopen("libXcursor.so.1")`, prototypes in the source |
| presenter | `XShmPutImage` (SYSV shared memory, 24/32-bit) with a non-SHM `XPutImage` fallback; HiDPI by integer scale | none — `dlopen("libXext.so.6")` |
| audio | ALSA `snd_pcm_*` via `dlopen("libasound.so.2")`, 22 kHz mono as the devices already produce | none |
| TrueType text | FreeType, built from its source tarball with zig cc into `/tmp/xbuild/freetype`, linked statically | one tarball |
| jump assembly | x86_64 twin (SysV: rbx, rbp, r12–r15); aarch64 keeps the arm64 code | — |

No development package is needed at build time: the binary links libc,
libpthread, libdl and the static FreeType, and finds X11 and ALSA on the
machine it runs on. The alternative — `libx11-dev`, `libasound2-dev` and
friends extracted from a distribution's `.deb` files into
`/tmp/xbuild/sysroot` and passed as `--sysroot` — keeps the same /tmp
discipline if linking directly is preferred. Wayland: through XWayland
(every current desktop ships it), or SDL3 vendored later if a native
Wayland surface is wanted.

Phases as for Windows, with the headless link first. **Running it**: the
colima VM already on this Mac is an aarch64 Linux — the drives run there
under Xvfb, the frames written by `hwh_write_png` and scored on the Mac
with the same tools.

### 4.3 The order

Windows first: the toolchain is already installed, the host APIs are the
original's own, and the Win16 → Win32 mapping is the one the HAL already
models. The shell's 26 functions written once for Windows name every
platform question the Linux shell then answers the same way.

## 5. The gates

The same as the Mac build's, on each port, from the frames the port
itself writes (`hwh_write_png`, `RECOMP_INPUT_SCRIPT`,
`RECOMP_CAPTURE_AT_SCRIPT_CLICK`, `RECOMP_PACING_ANCHOR`):

- the five plays, same-clock, `tools/time_warp_score.py` against the
  masters — the Mac build's 1.83 / 5.71 / 5.12 / 4.98 / 5.88;
- the editor's chrome, `work/modal/score.sh` / `tools/modal_diff.py`
  against the owner's 2x goldens — the Mac build's 4.26 / 5.12 / 7.26 /
  11.07 / 8.34;
- `cargo test -p hwh-tts` on the sidecar, on its target.

A port's frame that differs from the Mac build's on the same drive is the
port's defect, before any comparison to the goldens.

## 6. Decisions to take before the port starts

1. Windows x86_64 only, or an aarch64-windows build too (keeps the arm64
   assembly; needs the LLVM-mingw or MSVC toolchains)?
2. Linux: X11 through XWayland with run-time `dlopen` (§4.2, no
   build-time packages), or SDL3 vendored (Wayland native, one
   dependency)?
3. The Windows shell's dialog panels: real Win32 dialogs, or the
   owner-drawn popups the Mac shell draws (the chrome is already measured
   in that look)?
4. Where a Windows run is verified: a VM on this Mac (UTM, Parallels,
   VMware) or separate hardware.
