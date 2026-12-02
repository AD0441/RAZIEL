#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD="${1:?build directory required}"
OUTPUT="${2:?output executable required}"
CMAKE="$(command -v cmake)"
QMAKE="${RAZIEL_QMAKE:-$(command -v qmake)}"
mkdir -p "$BUILD/fftw-source" "$BUILD/fftw" "$BUILD/dream" "$(dirname "$OUTPUT")"
python3 - "$ROOT/Vendor/FFTW/fftw-3.3.11.tar.gz" <<'PY'
import pathlib,hashlib,sys
assert hashlib.sha256(pathlib.Path(sys.argv[1]).read_bytes()).hexdigest() == '5630c24cdeb33b131612f7eb4b1a9934234754f9f388ff8617458d0be6f239a1'
PY
if [[ ! -f "$BUILD/fftw-source/configure" ]]; then tar -xzf "$ROOT/Vendor/FFTW/fftw-3.3.11.tar.gz" -C "$BUILD/fftw-source" --strip-components=1; fi
if [[ ! -f "$BUILD/fftw/Makefile" ]]; then
 (cd "$BUILD/fftw" && "$BUILD/fftw-source/configure" --disable-shared --enable-static --enable-neon --disable-fortran CC=/usr/bin/clang CFLAGS='-O2 -arch arm64 -mmacosx-version-min=14.0')
fi
make -C "$BUILD/fftw" -j4
"$CMAKE" -S "$ROOT/Vendor/FAAD2" -B "$BUILD/faad" -DBUILD_SHARED_LIBS=OFF -DFAAD_BUILD_CLI=OFF -DCMAKE_BUILD_TYPE=Release -DCMAKE_OSX_ARCHITECTURES=arm64 -DCMAKE_OSX_DEPLOYMENT_TARGET=14.0
"$CMAKE" --build "$BUILD/faad" --target faad_drm -j4
(cd "$BUILD/dream" && "$QMAKE" "$ROOT/Vendor/Dream/dream.pro" 'CONFIG+=console sound release' 'CONFIG-=app_bundle' 'DEFINES+=USE_FAAD2_LIBRARY' \
 "RAZIEL_FFTW_ARCHIVE=$BUILD/fftw/.libs/libfftw3.a" "RAZIEL_FFTW_INCLUDE=$BUILD/fftw-source/api" \
 "RAZIEL_FAAD_ARCHIVE=$BUILD/faad/libfaad_drm.a" "RAZIEL_FAAD_INCLUDE=$ROOT/Vendor/FAAD2/include" \
 'QMAKE_MACOSX_DEPLOYMENT_TARGET=14.0' 'QMAKE_APPLE_DEVICE_ARCHS=arm64' && make -j4)
cp "$BUILD/dream/dream-raziel" "$OUTPUT"
