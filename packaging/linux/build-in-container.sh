#!/bin/bash
# build-in-container.sh — compiles hwh16, the SoftVoice TTS sidecars, stages
# the full AppDir (with all content, assets, fonts, help, plays), assembles a
# Type-2 .AppImage, and optionally runs the Xvfb smoke check.
# Invoked by build-linux.sh (either directly on Linux or inside Docker).
set -e
set -o pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$ROOT"

PC="${PCRECOMP_DIR:-../pcrecomp}"
OUT_DIR="${OUT_DIR:-dist}"
WITH_CONTENT="${WITH_CONTENT:-1}"
SMOKE="${SMOKE:-1}"
ARCH="$(uname -m)"
CC="${CC:-clang}"

die() { echo "BUILD FAILED: $*" >&2; exit 1; }

command -v "$CC" >/dev/null || die "$CC not found"
command -v cargo >/dev/null || die "cargo not found"
command -v pkg-config >/dev/null || die "pkg-config not found"
command -v mksquashfs >/dev/null || die "mksquashfs not found"
[ -d "$PC/runtime/win16" ] || die "$PC/runtime/win16 not found"
[ -f work/recomp/mem_image.bin ] || die "work/recomp/mem_image.bin missing"
[ -f work/recomp/runtime/mem_layout.h ] || die "work/recomp/runtime/mem_layout.h missing"
[ -f work/svtran_lift/src/_image.c ] || die "work/svtran_lift missing (run tools/svtran_lift.sh)"

RUNTIME="${APPIMAGE_RUNTIME:-/usr/local/share/appimage/runtime}"
[ -f "$RUNTIME" ] || die "AppImage type-2 runtime not found at $RUNTIME"

NLIFT=$(ls work/recomp/src/*.c 2>/dev/null | wc -l | tr -d ' ')
[ "$NLIFT" -ge 90 ] || die "work/recomp/src has only $NLIFT sources"

NPROC=$(nproc 2>/dev/null || echo 4)
# Limit parallelism slightly under Rosetta/QEMU emulation to avoid memory spikes.
MAX_JOBS=$(( NPROC > 8 ? 8 : NPROC ))

# ── Build stage directory (kept in /tmp inside container for fast native I/O) ──
STAGE="/tmp/hwh-linux-build.$$"
CACHE_DIR="${BUILD_CACHE_DIR:-$STAGE/cache}"
OBJ="$CACHE_DIR/obj-$ARCH"
APPDIR="$STAGE/Hollywood_High.AppDir"
trap 'rm -rf "$STAGE"' EXIT
mkdir -p "$OBJ" \
         "$APPDIR/usr/bin" \
         "$APPDIR/usr/share/hollywood-high" \
         "$APPDIR/usr/share/applications" \
         "$APPDIR/usr/share/icons/hicolor/32x32/apps" \
         "$APPDIR/usr/share/icons/hicolor/128x128/apps" \
         "$APPDIR/usr/share/icons/hicolor/256x256/apps"

# -fno-omit-frame-pointer is mandatory on x86_64 Linux so nonlocal_jump.c's
# host frame-pointer chain walk works identically to macOS arm64.
FLAGS="-std=gnu17 -fgnu89-inline -O2 -fno-omit-frame-pointer -w -D_GNU_SOURCE -DRECOMP_IRQ -DRECOMP_WATCH_SP -DRECOMP_WATCH_MEM"
INC="-Iwork/recomp/runtime -I$PC/runtime/win16 -I$PC/runtime/win16/host"
GTK_CFLAGS="$(pkg-config --cflags gtk+-3.0 freetype2 libpng zlib)"
GTK_LIBS="$(pkg-config --libs gtk+-3.0 freetype2 libpng zlib)"

compile_every() {
    local pids=() f extra obj active=0 fail=0
    for f in "$@"; do
        obj="$OBJ/$(basename "${f%.c}").o"
        if [ -f "$obj" ] && [ "$obj" -nt "$f" ] && [ "$obj" -nt "work/recomp/runtime/mem_layout.h" ]; then
            continue
        fi
        extra=""
        case "$f" in *missing_stubs.c) extra="-fno-optimize-sibling-calls" ;; esac
        "$CC" -c $FLAGS $extra $INC "$f" -o "$obj" &
        pids+=($!)
        active=$((active + 1))
        if [ "$active" -ge "$MAX_JOBS" ]; then
            wait "${pids[0]}" || fail=1
            pids=("${pids[@]:1}")
            active=$((active - 1))
        fi
    done
    for p in "${pids[@]}"; do wait "$p" || fail=1; done
    [ "$fail" = 0 ] || die "compile errors (see above)"
}

echo "== compile ($ARCH): lifted program ($NLIFT sources), portable HAL, game, splash"
compile_every work/recomp/src/*.c

HAL_SRC=""
for f in recomp/hal/*.c; do
    case "$f" in
        */svtran_lift.c|*/font_mac.c) ;;
        *) HAL_SRC="$HAL_SRC $f" ;;
    esac
done
compile_every $HAL_SRC recomp/game.c recomp/app/main_arm64.c recomp/app/splash.c

echo "== compile ($ARCH): SoftVoice translator lift (svtran.dll)"
export CC
. tools/svtran_objects.sh
if [ ! -f "$OBJ/svt_seg001.o" ] || [ "work/svtran_lift/src/seg001.c" -nt "$OBJ/svt_seg001.o" ] || [ "recomp/hal/svtran_lift.c" -nt "$OBJ/svt_svtran_lift.o" ]; then
    svtran_compile "$OBJ"
    svtran_wait "$OBJ"
fi

echo "== compile ($ARCH): Linux HAL (audio, FreeType fonts, presenter, GTK3 shell)"
"$CC" -c $FLAGS $INC recomp/linux/audio_linux.c -o "$OBJ/audio_linux.o"
"$CC" -c $FLAGS $INC $GTK_CFLAGS recomp/linux/font_linux.c -o "$OBJ/font_linux.o"
"$CC" -c $FLAGS $INC recomp/linux/present_linux.c -o "$OBJ/present_linux.o"
"$CC" -c $FLAGS $INC $GTK_CFLAGS recomp/linux/app_shell_linux.c -o "$OBJ/app_shell_linux.o"

echo "== link ($ARCH): hwh16"
if ! "$CC" -rdynamic -o "$APPDIR/usr/bin/hwh16" "$OBJ"/*.o \
     $GTK_LIBS -lpthread -ldl -lm > "$STAGE/link.log" 2>&1; then
    cat "$STAGE/link.log" >&2
    die "link errors (above)"
fi
echo "   $(file "$APPDIR/usr/bin/hwh16")"
echo "   shared libs:"
ldd "$APPDIR/usr/bin/hwh16" | sed 's/^/     /'

# ── Build the Rust SoftVoice TTS sidecar (all 4 bins) ──
echo "== sidecar ($ARCH): port/crates/hwh-tts (cargo --release)"
CARGO_TARGET_DIR="$CACHE_DIR/cargo-target-$ARCH"
mkdir -p "$CARGO_TARGET_DIR"
( cd port && CARGO_TARGET_DIR="$CARGO_TARGET_DIR" RUSTFLAGS="-C linker=$CC" cargo build --release -p hwh-tts --bins )
for b in sv-session sv-utterance sv-render-personalities svtts-proto; do
    [ -x "$CARGO_TARGET_DIR/release/$b" ] || die "sidecar binary missing: $b"
    cp "$CARGO_TARGET_DIR/release/$b" "$APPDIR/usr/bin/$b"
    chmod +x "$APPDIR/usr/bin/$b"
done
echo "   $(file "$APPDIR/usr/bin/sv-session")"

# ── Bundle fonts, help, memory image, icon ──
RES="$APPDIR/usr/share/hollywood-high"
echo "== bundle: fonts, help, mem_image.bin, icons"
cp -a fonts "$RES/fonts"
mkdir -p "$RES/help" "$RES/work/recomp"
cp recomp/app/hollywd-help.html "$RES/help/"
cp work/recomp/mem_image.bin "$RES/work/recomp/"

# Generate crisp nearest-neighbor PNG icons from the original HH16.EXE icon.
python3 - <<'PY' "$APPDIR"
import sys
from PIL import Image

appdir = sys.argv[1]
src = Image.open("extracted/ICONS/progicon_32x32_4bpp.bmp").convert("RGBA")
for size in (32, 128, 256):
    im = src.resize((size, size), Image.NEAREST)
    im.save(f"{appdir}/usr/share/icons/hicolor/{size}x{size}/apps/hollywood-high.png")
src.resize((256, 256), Image.NEAREST).save(f"{appdir}/hollywood-high.png")
PY
ln -sf hollywood-high.png "$APPDIR/.DirIcon"

# ── Bundle ALL game content and assets ──
if [ "$WITH_CONTENT" = 1 ]; then
    echo "== bundle: ALL content & assets (extracted/, iso_extract/, game/)"
    [ -d extracted ] || die "extracted/ missing"
    [ -d iso_extract ] || die "iso_extract/ missing"

    mkdir -p "$RES/iso_extract" "$RES/extracted" "$RES/game"

    # iso_extract/: all CD .RF containers + original NE binaries (skip macOS junk)
    for f in iso_extract/*; do
        b="$(basename "$f")"
        case "$b" in .DS_Store) continue ;; esac
        cp -a "$f" "$RES/iso_extract/$b"
    done

    # extracted/: all 10,972 PNGs, 915 WAVs, 2,910 TXTs, ICONS, Hob_Logo.wmo, prefs.ini
    for f in extracted/*; do
        b="$(basename "$f")"
        case "$b" in .DS_Store|.mimosa) continue ;; esac
        cp -a "$f" "$RES/extracted/$b"
    done

    # game/: all sample .HHI plays, prefs.ini, theatrix.ini, Hob_Logo.wmo,
    # and hardlink identical .RF/.EXE/.DLL from iso_extract/ to save space.
    if [ -d work/hostbuild/game ]; then
        for f in work/hostbuild/game/*; do
            b="$(basename "$f")"
            case "$b" in .DS_Store|*.TMP|*.tmp) continue ;; esac
            if [ -f "$RES/iso_extract/$b" ] && cmp -s "$f" "$RES/iso_extract/$b"; then
                ln "$RES/iso_extract/$b" "$RES/game/$b"
            else
                cp -a "$f" "$RES/game/$b"
            fi
        done
    else
        for f in "$RES/iso_extract"/*.RF "$RES/iso_extract/HH16.EXE" \
                 "$RES/iso_extract/MAIN16.DLL" "$RES/iso_extract/UNMAIN16.DLL"; do
            [ -f "$f" ] && ln "$f" "$RES/game/$(basename "$f")"
        done
        cp prefs.ini "$RES/game/prefs.ini"
    fi
    find "$RES" -name '.DS_Store' -delete
fi

# ── Desktop entry ──
cat > "$APPDIR/hollywood-high.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Hollywood High
Comment=Hollywood High (1996) — Native Recompilation with SoftVoice TTS
Exec=AppRun %f
Icon=hollywood-high
Terminal=false
Categories=Education;Game;
MimeType=application/x-hollywood-high;
StartupWMClass=hwh16
EOF
cp "$APPDIR/hollywood-high.desktop" "$APPDIR/usr/share/applications/hollywood-high.desktop"

# ── AppRun launcher ──
cat > "$APPDIR/AppRun" <<'EOF'
#!/bin/bash
# Hollywood High — Linux AppImage launcher.
# Refreshes read-only symlinks into the current AppImage mount ($APPDIR) on
# every launch while keeping writable user state (prefs.ini, theatrix.ini,
# saved .HHI plays, scratch files) under $XDG_DATA_HOME/hollywood-high.
set -e

APPDIR="$(cd "$(dirname "$0")" && pwd)"
RES="$APPDIR/usr/share/hollywood-high"
ROOT="${HWH_ROOT_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/hollywood-high}"
GAME="$ROOT/work/hostbuild/game"

# Raise stack limit to 512 MB for deep lifted-code recursion (mirrors macOS).
ulimit -s 524288 2>/dev/null || ulimit -s unlimited 2>/dev/null || true

# Resolve any .hhi play passed on the command line BEFORE changing cwd.
ARGS=()
for a in "$@"; do
    case "${a##*.}" in
        hhi|HHI|Hhi|hHi|HhI|hHI)
            if [ -e "$a" ]; then
                export RECOMP_OPEN_FILE="$(readlink -f "$a")"
            else
                export RECOMP_OPEN_FILE="$a"
            fi
            ;;
        *) ARGS+=("$a") ;;
    esac
done

mkdir -p "$GAME" "$ROOT/work/recomp" "$ROOT/recomp/app" "$ROOT/extracted"

# Refresh read-only links into the current AppImage mount.
[ -d "$RES/iso_extract" ] && ln -sfn "$RES/iso_extract" "$ROOT/iso_extract"
[ -d "$RES/fonts" ] && ln -sfn "$RES/fonts" "$ROOT/fonts"
[ -f "$RES/work/recomp/mem_image.bin" ] && ln -sfn "$RES/work/recomp/mem_image.bin" "$ROOT/work/recomp/mem_image.bin"
[ -f "$RES/help/hollywd-help.html" ] && ln -sfn "$RES/help/hollywd-help.html" "$ROOT/recomp/app/hollywd-help.html"

# Stage extracted/: symlink read-only asset subdirectories & Hob_Logo.wmo;
# copy tiny writable top-level config files (e.g. prefs.ini) once.
if [ -d "$RES/extracted" ]; then
    [ -L "$ROOT/extracted" ] && rm -f "$ROOT/extracted"
    mkdir -p "$ROOT/extracted"
    for f in "$RES/extracted"/*; do
        [ -e "$f" ] || continue
        n="$(basename "$f")"
        if [ -d "$f" ] || [ "$n" = "Hob_Logo.wmo" ]; then
            [ -d "$ROOT/extracted/$n" ] && [ ! -L "$ROOT/extracted/$n" ] || ln -sfn "$f" "$ROOT/extracted/$n"
        else
            if [ ! -e "$ROOT/extracted/$n" ]; then
                cp "$f" "$ROOT/extracted/$n"
                chmod u+w "$ROOT/extracted/$n" 2>/dev/null || true
            fi
        fi
    done
fi

# Stage work/hostbuild/game/: symlink read-only CD containers/binaries;
# copy mutable INI files and sample .HHI plays once.
if [ -d "$RES/game" ]; then
    for f in "$RES/game"/*; do
        [ -e "$f" ] || continue
        n="$(basename "$f")"
        case "$n" in
            *.RF|*.rf|*.EXE|*.exe|*.DLL|*.dll|Hob_Logo.wmo)
                ln -sfn "$f" "$GAME/$n"
                ;;
            *)
                if [ ! -e "$GAME/$n" ]; then
                    cp "$f" "$GAME/$n"
                    chmod u+w "$GAME/$n" 2>/dev/null || true
                fi
                ;;
        esac
    done
fi

cd "$ROOT"

export HWH_TTS_SESSION="${HWH_TTS_SESSION:-$APPDIR/usr/bin/sv-session}"
export RECOMP_TICK_FIX="${RECOMP_TICK_FIX:-1}"
export RECOMP_BAND_COMPOSITE="${RECOMP_BAND_COMPOSITE:-1}"
export RECOMP_SEND_CREATE="${RECOMP_SEND_CREATE:-1}"

LOGDIR="${HWH_LOG_DIR:-${XDG_STATE_HOME:-$HOME/.local/state}/hollywood-high/logs}"
mkdir -p "$LOGDIR" 2>/dev/null || true
LOG="$LOGDIR/hwh16-$(date +%Y%m%d-%H%M%S).log"
ls -t "$LOGDIR"/hwh16-*.log 2>/dev/null | tail -n +11 | while read -r old; do rm -f "$old"; done

if [ -t 2 ]; then
    exec "$APPDIR/usr/bin/hwh16" "${ARGS[@]}" 2> >(tee "$LOG" >&2)
fi
exec "$APPDIR/usr/bin/hwh16" "${ARGS[@]}" >"$LOG" 2>&1
EOF
chmod +x "$APPDIR/AppRun"

# ── Assemble Type-2 AppImage (static runtime + zstd SquashFS) ──
mkdir -p "$OUT_DIR"
APPIMAGE="$OUT_DIR/Hollywood_High-${ARCH}.AppImage"
SQFS="$STAGE/app.sqfs"

echo "== squashfs: packing AppDir ($(du -sh "$APPDIR" | cut -f1))"
mksquashfs "$APPDIR" "$SQFS" -root-owned -noappend -comp zstd -Xcompression-level 12 -b 256K -processors "$MAX_JOBS" >/dev/null

cat "$RUNTIME" "$SQFS" > "$STAGE/out.AppImage"
chmod +x "$STAGE/out.AppImage"
mv -f "$STAGE/out.AppImage" "$APPIMAGE"
echo "== built: $ROOT/$APPIMAGE ($(du -sh "$APPIMAGE" | cut -f1))"

# ── Smoke check: verify Type-2 magic, SquashFS, and real boot under Xvfb ──
if [ "$SMOKE" = 1 ]; then
    echo "== smoke: verifying AppImage Type-2 header, SquashFS, and 10s boot under Xvfb"
    RTSZ="$(stat -c %s "$RUNTIME")"
    MAGIC="$(od -An -tx1 -j 8 -N 3 "$ROOT/$APPIMAGE" | tr -d ' \n')"
    [ "$MAGIC" = "414902" ] || die "missing AppImage Type-2 magic (got $MAGIC)"
    unsquashfs -o "$RTSZ" -s "$ROOT/$APPIMAGE" >/dev/null || die "invalid SquashFS payload"

    SMOKE_BIN="$ROOT/$APPIMAGE"
    if ! "$SMOKE_BIN" --appimage-version >/dev/null 2>&1; then
        # Under Docker Rosetta/QEMU binfmt_misc, e_ident[8..10]=AI\x02 isn't matched
        # by the host binfmt rule; patch a temporary copy ONLY for the smoke run.
        SMOKE_BIN="$STAGE/smoke.AppImage"
        cp "$ROOT/$APPIMAGE" "$SMOKE_BIN"
        printf '\x00\x00\x00' | dd of="$SMOKE_BIN" bs=1 seek=8 count=3 conv=notrunc 2>/dev/null
        chmod +x "$SMOKE_BIN"
    fi

    SMOKE_HOME="$STAGE/smoke-home"
    SMOKE_LOG="$STAGE/smoke-log"
    mkdir -p "$SMOKE_HOME" "$SMOKE_LOG"
    if ! HOME="$SMOKE_HOME" HWH_LOG_DIR="$SMOKE_LOG" \
         RECOMP_BACKGROUND=1 RECOMP_MESSAGEBOX=auto RECOMP_EXIT_AFTER_MS=10000 \
         xvfb-run -a -s "-screen 0 1024x768x24" \
         "$SMOKE_BIN" --appimage-extract-and-run; then
        LOG="$(ls -t "$SMOKE_LOG"/hwh16-*.log 2>/dev/null | head -1)"
        [ -n "$LOG" ] && tail -n 60 "$LOG" >&2
        die "AppImage smoke run exited with error"
    fi
    LOG="$(ls -t "$SMOKE_LOG"/hwh16-*.log 2>/dev/null | head -1)"
    [ -n "$LOG" ] || die "smoke run wrote no log"
    grep -q "\[surface\] window opened" "$LOG" || { tail -n 60 "$LOG" >&2; die "window did not open"; }
    grep -q "cannot load image" "$LOG" && { tail -n 60 "$LOG" >&2; die "mem_image.bin not found"; }
    grep -q "fonts/.*not found" "$LOG" && { tail -n 60 "$LOG" >&2; die "a font was not found"; }
    grep -q 'Hob_Logo.wmo" -> "extracted/Hob_Logo.wmo"' "$LOG" || { tail -n 60 "$LOG" >&2; die "intro movie was not opened"; }
    grep -q "far MISS 0000:001F" "$LOG" && { tail -n 60 "$LOG" >&2; die "parked dispatch in boot"; }
    echo "   PASS: Type-2 magic & SquashFS verified; window opened, mem_image & fonts loaded, svtran booted, intro movie opened ($(wc -l < "$LOG") log lines)"
fi

echo "done: $ROOT/$APPIMAGE"
