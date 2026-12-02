#!/bin/bash
# build-windows.sh — builds a single self-contained Windows 11 (AMD64) .exe in /tmp
# containing hwh16.exe, the SoftVoice TTS sidecars, fonts, help, mem_image.bin,
# and all game assets & sample plays (deduplicated + zstd-compressed).
#
#   ./build-windows.sh [--out /tmp/Hollywood_High-Windows-x64.exe]
#
# All intermediate build artifacts live under /tmp/hwh-win64 (nothing lands in
# the repo). Requires Homebrew mingw-w64, Apple clang, rustup x86_64-pc-windows-gnu,
# Python 3.14 (compression.zstd), and ../pcrecomp.
set -e
set -o pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

OUT_EXE="/tmp/Hollywood_High-Windows-x64.exe"
while [ $# -gt 0 ]; do
    case "$1" in
        --out) OUT_EXE="$2"; shift 2 ;;
        -h|--help) sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
        *) echo "unknown option: $1" >&2; exit 2 ;;
    esac
done

MGW=/opt/homebrew/opt/mingw-w64/toolchain-x86_64
PC=../pcrecomp
BASE=/tmp/hwh-win64
OBJ="$BASE/obj"
BIN="$BASE/bin"
mkdir -p "$BASE/src" "$BASE/zlib" "$BASE/zstd" "$OBJ" "$BIN"

die() { echo "BUILD FAILED: $*" >&2; exit 1; }

[ -d "$MGW" ] || die "mingw-w64 not found at $MGW"
[ -d "$PC/runtime/win16" ] || die "$PC/runtime/win16 not found"
[ -f work/recomp/mem_image.bin ] || die "work/recomp/mem_image.bin missing"
[ -f work/svtran_lift/src/_image.c ] || die "work/svtran_lift missing"
command -v x86_64-w64-mingw32-gcc >/dev/null || die "x86_64-w64-mingw32-gcc not found"
command -v x86_64-w64-mingw32-windres >/dev/null || die "x86_64-w64-mingw32-windres not found"

# ── 1. Ensure zlib and zstd static libs in /tmp/hwh-win64 ──
if [ ! -f "$BASE/zlib/libz.a" ]; then
    echo "== build: zlib 1.3.1 (x86_64-w64-mingw32)"
    curl -fsSL -o "$BASE/src/zlib.tar.gz" https://github.com/madler/zlib/releases/download/v1.3.1/zlib-1.3.1.tar.gz
    tar -xzf "$BASE/src/zlib.tar.gz" -C "$BASE/src"
    for f in "$BASE/src/zlib-1.3.1"/*.c; do
        clang -target x86_64-w64-mingw32 --sysroot="$MGW" -I"$MGW/x86_64-w64-mingw32/include" \
            -O2 -w -c "$f" -o "$BASE/zlib/$(basename "${f%.c}").o" &
    done
    wait
    x86_64-w64-mingw32-gcc-ar rcs "$BASE/zlib/libz.a" "$BASE/zlib"/*.o
    cp "$BASE/src/zlib-1.3.1/zlib.h" "$BASE/src/zlib-1.3.1/zconf.h" "$BASE/zlib/"
fi

if [ ! -f "$BASE/zstd/libzstd_dec.a" ]; then
    echo "== build: zstd 1.5.6 decompressor (x86_64-w64-mingw32)"
    curl -fsSL -o "$BASE/src/zstd.tar.gz" https://github.com/facebook/zstd/releases/download/v1.5.6/zstd-1.5.6.tar.gz
    tar -xzf "$BASE/src/zstd.tar.gz" -C "$BASE/src"
    ZSRC="$BASE/src/zstd-1.5.6/lib"
    for f in "$ZSRC/common"/*.c "$ZSRC/decompress"/*.c; do
        case "$f" in *pool.c|*threading.c) continue ;; esac
        clang -target x86_64-w64-mingw32 --sysroot="$MGW" -I"$MGW/x86_64-w64-mingw32/include" \
            -I"$ZSRC" -I"$ZSRC/common" -DZSTD_DISABLE_ASM -O2 -w -c "$f" \
            -o "$BASE/zstd/$(basename "${f%.c}").o" &
    done
    wait
    x86_64-w64-mingw32-gcc-ar rcs "$BASE/zstd/libzstd_dec.a" "$BASE/zstd"/*.o
    cp "$ZSRC/zstd.h" "$BASE/zstd/"
fi

# ── 2. Compile hwh16.exe ──
CFLAGS="-target x86_64-w64-mingw32 --sysroot=$MGW -I$MGW/x86_64-w64-mingw32/include -I$BASE/zlib \
        -std=gnu17 -fgnu89-inline -O2 -fno-omit-frame-pointer -w \
        -DRECOMP_IRQ -DRECOMP_WATCH_SP -DRECOMP_WATCH_MEM"
INC="-Iwork/recomp/runtime -I$PC/runtime/win16 -I$PC/runtime/win16/host"

NPROC=$(sysctl -n hw.ncpu 2>/dev/null || echo 8)
MAX_JOBS=$(( NPROC > 10 ? 10 : NPROC ))

compile_every() {
    local pids=() f extra obj active=0 fail=0
    for f in "$@"; do
        obj="$OBJ/$(basename "${f%.c}").o"
        if [ -f "$obj" ] && [ "$obj" -nt "$f" ] && [ "$obj" -nt "work/recomp/runtime/mem_layout.h" ]; then
            continue
        fi
        extra=""
        case "$f" in *missing_stubs.c) extra="-fno-optimize-sibling-calls" ;; esac
        clang -c $CFLAGS $extra $INC "$f" -o "$obj" &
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

NLIFT=$(ls work/recomp/src/*.c 2>/dev/null | wc -l | tr -d ' ')
echo "== compile (x86_64-w64-mingw32): lifted program ($NLIFT sources), portable HAL, game, splash"
compile_every work/recomp/src/*.c

HAL_SRC=""
for f in recomp/hal/*.c; do
    case "$f" in */svtran_lift.c|*/font_mac.c) ;; *) HAL_SRC="$HAL_SRC $f" ;; esac
done
compile_every $HAL_SRC recomp/game.c recomp/app/main_arm64.c recomp/app/splash.c

echo "== compile (x86_64-w64-mingw32): SoftVoice translator lift (svtran.dll)"
SVT_INC="-Iwork/svtran_lift/runtime $INC"
SVT_PIDS=()
for f in work/svtran_lift/src/*.c recomp/hal/svtran_lift.c; do
    case "$f" in */_win16_stubs.c) continue ;; esac
    obj="$OBJ/svt_$(basename "${f%.c}").o"
    if [ -f "$obj" ] && [ "$obj" -nt "$f" ]; then continue; fi
    clang -c $CFLAGS $SVT_INC "$f" -o "$obj" &
    SVT_PIDS+=($!)
done
for p in "${SVT_PIDS[@]}"; do wait "$p" || die "svtran compile error"; done

echo "== compile (x86_64-w64-mingw32): Windows HAL (audio, GDI fonts, presenter, Win32 shell)"
for f in recomp/win/audio_win.c recomp/win/font_win.c recomp/win/present_win.c recomp/win/app_shell_win.c; do
    obj="$OBJ/$(basename "${f%.c}").o"
    clang -c $CFLAGS $INC "$f" -o "$obj"
done

echo "== resource: icon + DPI manifest"
x86_64-w64-mingw32-windres -i recomp/win/hwh.rc -o "$OBJ/hwh_res.o"

echo "== link: hwh16.exe (512 MB stack reserve, static runtime)"
if ! x86_64-w64-mingw32-gcc -o "$BIN/hwh16.exe" "$OBJ"/*.o "$BASE/zlib/libz.a" \
     -mwindows -static -static-libgcc \
     -Wl,--stack,0x20000000 \
     -Wl,-Bstatic -lpthread -Wl,-Bdynamic \
     -lgdi32 -luser32 -lcomdlg32 -lshell32 -lwinmm -lm > "$BASE/link.log" 2>&1; then
    cat "$BASE/link.log" >&2
    die "hwh16.exe link failed"
fi
echo "   $(file "$BIN/hwh16.exe")"
echo "   hwh16.exe DLL imports:"
x86_64-w64-mingw32-objdump -p "$BIN/hwh16.exe" | grep "DLL Name:" | sed 's/^/     /'

# ── 3. Build Rust SoftVoice TTS sidecars for x86_64-pc-windows-gnu ──
echo "== sidecar (x86_64-pc-windows-gnu): port/crates/hwh-tts (cargo --release)"
(
    cd port
    RUSTC="$HOME/.cargo/bin/rustc" \
    CARGO_TARGET_DIR="$BASE/cargo-target" \
    CARGO_TARGET_X86_64_PC_WINDOWS_GNU_LINKER=x86_64-w64-mingw32-gcc \
    RUSTFLAGS="-C target-feature=+crt-static" \
    "$HOME/.cargo/bin/cargo" build --release --target x86_64-pc-windows-gnu -p hwh-tts --bins
)
for b in sv-session sv-utterance sv-render-personalities svtts-proto; do
    src="$BASE/cargo-target/x86_64-pc-windows-gnu/release/$b.exe"
    [ -f "$src" ] || die "missing sidecar $src"
    cp "$src" "$BIN/$b.exe"
done
echo "   sv-session.exe DLL imports:"
x86_64-w64-mingw32-objdump -p "$BIN/sv-session.exe" | grep "DLL Name:" | sed 's/^/     /'

# ── 4. Compile single-EXE self-extracting launcher stub ──
echo "== compile & link: single-EXE launcher stub"
clang -target x86_64-w64-mingw32 --sysroot="$MGW" -I"$MGW/x86_64-w64-mingw32/include" \
    -I"$BASE/zstd" -O2 -Wall -Wextra -c recomp/win/sfx_launcher.c -o "$BASE/sfx_launcher.o"
x86_64-w64-mingw32-gcc -o "$BASE/launcher_stub.exe" "$BASE/sfx_launcher.o" "$OBJ/hwh_res.o" \
    "$BASE/zstd/libzstd_dec.a" -mwindows -static -static-libgcc -lgdi32 -luser32
echo "   launcher_stub.exe DLL imports:"
x86_64-w64-mingw32-objdump -p "$BASE/launcher_stub.exe" | grep "DLL Name:" | sed 's/^/     /'

# ── 5. Pack ALL binaries, assets, content, fonts, help, and plays into one .exe ──
echo "== pack: creating zstd-compressed single EXE -> $OUT_EXE"
python3 - <<'PY' "$BASE/launcher_stub.exe" "$BIN" "$OUT_EXE"
import hashlib, os, struct, sys
from compression import zstd

stub_path, bin_dir, out_path = sys.argv[1], sys.argv[2], sys.argv[3]

entries = [] # (kind, rel, src_or_target)

def add_file(rel, src):
    entries.append((1, rel.replace("\\", "/"), src))

def add_tree(rel_root, src_dir, skip_names=(), skip_exts=()):
    for dp, dns, fns in os.walk(src_dir):
        dns[:] = sorted(d for d in dns if d not in skip_names)
        for fn in sorted(fns):
            if fn in skip_names:
                continue
            if any(fn.lower().endswith(e) for e in skip_exts):
                continue
            full = os.path.join(dp, fn)
            rel = os.path.join(rel_root, os.path.relpath(full, src_dir))
            add_file(rel, full)

# Binaries
for b in ("hwh16.exe", "sv-session.exe", "sv-utterance.exe", "sv-render-personalities.exe", "svtts-proto.exe"):
    add_file(f"bin/{b}", os.path.join(bin_dir, b))

# Memory image, help, fonts
add_file("work/recomp/mem_image.bin", "work/recomp/mem_image.bin")
add_file("recomp/app/hollywd-help.html", "recomp/app/hollywd-help.html")
add_tree("fonts", "fonts", skip_names=(".DS_Store",))

# iso_extract/ (record hashes for deduplication with work/hostbuild/game/)
iso_hashes = {}
for fn in sorted(os.listdir("iso_extract")):
    if fn == ".DS_Store":
        continue
    full = os.path.join("iso_extract", fn)
    if os.path.isfile(full):
        rel = f"iso_extract/{fn}"
        add_file(rel, full)
        with open(full, "rb") as f:
            iso_hashes[fn] = (hashlib.sha256(f.read()).digest(), rel)

# extracted/ (all 10,972 PNGs, 915 WAVs, 2,910 TXTs, ICONS, Hob_Logo.wmo, prefs.ini)
add_tree("extracted", "extracted", skip_names=(".DS_Store", ".mimosa"))

# work/hostbuild/game/ (deduplicate identical files against iso_extract/ via hardlink records)
game_src = "work/hostbuild/game"
n_hardlinks = 0
for fn in sorted(os.listdir(game_src)):
    if fn == ".DS_Store" or fn.lower().endswith(".tmp"):
        continue
    full = os.path.join(game_src, fn)
    if not os.path.isfile(full):
        continue
    rel = f"work/hostbuild/game/{fn}"
    if fn in iso_hashes:
        with open(full, "rb") as f:
            h = hashlib.sha256(f.read()).digest()
        if h == iso_hashes[fn][0]:
            entries.append((2, rel, iso_hashes[fn][1]))
            n_hardlinks += 1
            continue
    add_file(rel, full)

with open(stub_path, "rb") as f:
    stub = f.read()

tmp_out = out_path + ".tmp"
payload_off = len(stub)
raw_bytes = 0
h_bundle = hashlib.sha256()

with open(tmp_out, "wb") as out:
    out.write(stub)
    comp = zstd.ZstdCompressor(level=12)

    def emit(data: bytes):
        global raw_bytes
        raw_bytes += len(data)
        c = comp.compress(data)
        if c:
            h_bundle.update(c)
            out.write(c)

    for kind, rel, arg in entries:
        rb = rel.encode("utf-8")
        if kind == 1:
            fsz = os.path.getsize(arg)
            emit(struct.pack("<BHQ", 1, len(rb), fsz) + rb)
            with open(arg, "rb") as sf:
                while True:
                    chunk = sf.read(256 * 1024)
                    if not chunk:
                        break
                    emit(chunk)
        else:
            tb = arg.encode("utf-8")
            emit(struct.pack("<BHH", 2, len(rb), len(tb)) + rb + tb)

    emit(b"\x00") # end of archive
    tail = comp.flush()
    if tail:
        h_bundle.update(tail)
        out.write(tail)

    payload_size = out.tell() - payload_off
    bundle_id = struct.unpack("<Q", h_bundle.digest()[:8])[0]
    footer = b"HWHPK001" + struct.pack("<QQQ", payload_off, payload_size, bundle_id)
    out.write(footer)

os.replace(tmp_out, out_path)
total = os.path.getsize(out_path)
print(f"   packed {len(entries)} entries ({n_hardlinks} hardlinked), raw {raw_bytes/1048576:.1f} MiB -> exe {total/1048576:.1f} MiB (bundle_id={bundle_id:016x})")
PY

ls -lh "$OUT_EXE"
file "$OUT_EXE"
echo "done: $OUT_EXE"
