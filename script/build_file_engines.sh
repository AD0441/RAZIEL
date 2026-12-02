#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD="${1:?build directory required}"
OUTPUT="${2:?output directory required}"
CMAKE="$(command -v cmake || true)"
if [[ -z "$CMAKE" ]]; then echo 'cmake required for file engines' >&2; exit 2; fi
mkdir -p "$OUTPUT"
"$CMAKE" -S "$ROOT/Vendor/Codec2" -B "$BUILD/codec2" -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=OFF -DUNITTEST=OFF -DLPCNET=OFF -DCMAKE_OSX_ARCHITECTURES=arm64 -DCMAKE_OSX_DEPLOYMENT_TARGET=14.0
"$CMAKE" --build "$BUILD/codec2" --target freedv_rx -j 4
cp "$BUILD/codec2/src/freedv_rx" "$OUTPUT/freedv_rx"
"$CMAKE" -S "$ROOT/Vendor/AISCatcher" -B "$BUILD/ais" -DMINIMAL=ON -DRTLSDR=OFF -DAIRSPY=OFF -DSDRPLAY=OFF -DAIRSPYHF=OFF -DHACKRF=OFF -DHYDRASDR=OFF -DZLIB=OFF -DCMAKE_OSX_ARCHITECTURES=arm64 -DCMAKE_OSX_DEPLOYMENT_TARGET=14.0
"$CMAKE" --build "$BUILD/ais" -j 4
cp "$BUILD/ais/AIS-catcher" "$OUTPUT/AIS-catcher"
"$CMAKE" -S "$ROOT/Vendor/RTL433" -B "$BUILD/rtl433" -DENABLE_RTLSDR=OFF -DENABLE_SOAPYSDR=OFF -DENABLE_OPENSSL=OFF -DBUILD_TESTING=OFF -DCMAKE_OSX_ARCHITECTURES=arm64 -DCMAKE_OSX_DEPLOYMENT_TARGET=14.0
"$CMAKE" --build "$BUILD/rtl433" --target rtl_433 -j 4
cp "$BUILD/rtl433/src/rtl_433" "$OUTPUT/rtl_433"
"$CMAKE" -S "$ROOT/Vendor/DireWolf" -B "$BUILD/direwolf" -DCMAKE_BUILD_TYPE=Release -DOPTIONAL_DNSSD=OFF -DUNITTEST=OFF -DCMAKE_DISABLE_FIND_PACKAGE_GPSD=ON -DCMAKE_DISABLE_FIND_PACKAGE_hamlib=ON -DCMAKE_OSX_ARCHITECTURES=arm64 -DCMAKE_OSX_DEPLOYMENT_TARGET=14.0
"$CMAKE" --build "$BUILD/direwolf" --target atest gen_packets -j 4
cp "$BUILD/direwolf/src/atest" "$OUTPUT/atest"
CARGO="${RAZIEL_CARGO:-$(command -v cargo || true)}"
if [[ -z "$CARGO" ]]; then echo 'Rust/cargo and protoc required for the xng file engine' >&2; exit 2; fi
MACOSX_DEPLOYMENT_TARGET=14.0 CARGO_BUILD_JOBS=4 CARGO_TARGET_DIR="$BUILD/xng" "$CARGO" build --manifest-path "$ROOT/Vendor/XNG/Cargo.toml" --release --locked --no-default-features --bin xng
cp "$BUILD/xng/release/xng" "$OUTPUT/xng"

python3 - "$ROOT/Vendor/XNG/Cargo.lock" "$ROOT/Vendor/XNG/XNG-DEPENDENCY-LICENSES.txt" <<'PYNOTICE'
import hashlib,pathlib,sys
expected='Cargo.lock SHA256: '+hashlib.sha256(pathlib.Path(sys.argv[1]).read_bytes()).hexdigest()
if expected not in pathlib.Path(sys.argv[2]).read_text().splitlines():
 raise SystemExit('Refresh XNG dependency notices for the updated Cargo.lock before packaging.')
PYNOTICE
