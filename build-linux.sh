#!/bin/bash
# build-linux.sh — builds a self-contained native Linux Type-2 .AppImage for
# Hollywood High (lifted engine + Linux GTK3/Cairo/FreeType/Pulse/ALSA HAL +
# Rust SoftVoice TTS sidecars + all content, assets, fonts, help, sample plays).
#
#   ./build-linux.sh [--arch x86_64|aarch64] [--out DIR] [--no-content] [--no-smoke] [--native]
#
# On macOS (or any host with Docker), builds inside the reproducible Ubuntu 22.04
# container (packaging/linux/Dockerfile.appimage) targeting linux/amd64 (default)
# or linux/arm64, and writes dist/Hollywood_High-<arch>.AppImage.
# On native Linux with the dependencies installed, pass --native to build directly.
set -e
set -o pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

ARCH=x86_64
OUT_DIR=dist
WITH_CONTENT=1
SMOKE=1
NATIVE=0

while [ $# -gt 0 ]; do
    case "$1" in
        --arch)       ARCH="$2"; shift 2 ;;
        --out)        OUT_DIR="$2"; shift 2 ;;
        --no-content) WITH_CONTENT=0; shift ;;
        --no-smoke)   SMOKE=0; shift ;;
        --native)     NATIVE=1; shift ;;
        -h|--help)
            sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'
            exit 0
            ;;
        *) echo "unknown option: $1" >&2; exit 2 ;;
    esac
done

case "$ARCH" in
    x86_64|amd64)  ARCH=x86_64;  DOCKER_PLAT=linux/amd64 ;;
    aarch64|arm64) ARCH=aarch64; DOCKER_PLAT=linux/arm64 ;;
    *) echo "unsupported --arch: $ARCH (use x86_64 or aarch64)" >&2; exit 2 ;;
esac

if [ "$NATIVE" = 1 ]; then
    OUT_DIR="$OUT_DIR" WITH_CONTENT="$WITH_CONTENT" SMOKE="$SMOKE" \
        exec bash packaging/linux/build-in-container.sh
fi

command -v docker >/dev/null || { echo "docker not found (or pass --native on Linux)" >&2; exit 1; }
PC_ABS="$(cd ../pcrecomp && pwd)" || { echo "../pcrecomp not found" >&2; exit 1; }

IMAGE="hwh-linux-appimage-builder:${ARCH}"
echo "== docker: ensuring builder image $IMAGE ($DOCKER_PLAT)"
docker build --platform "$DOCKER_PLAT" \
    -t "$IMAGE" \
    -f packaging/linux/Dockerfile.appimage \
    packaging/linux

echo "== docker: building dist/Hollywood_High-${ARCH}.AppImage"
docker run --rm --platform "$DOCKER_PLAT" \
    -v "$ROOT:/src/hwh-decompiled" \
    -v "$PC_ABS:/src/pcrecomp:ro" \
    -v "hwh-linux-cache-${ARCH}:/cache" \
    -e PCRECOMP_DIR=/src/pcrecomp \
    -e BUILD_CACHE_DIR=/cache \
    -e OUT_DIR="$OUT_DIR" \
    -e WITH_CONTENT="$WITH_CONTENT" \
    -e SMOKE="$SMOKE" \
    "$IMAGE" \
    bash /src/hwh-decompiled/packaging/linux/build-in-container.sh
