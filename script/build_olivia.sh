#!/usr/bin/env bash
set -euo pipefail
RADIO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUTPUT="${1:-$RADIO_ROOT/.build/olivia-helper}"
mkdir -p "$(dirname "$OUTPUT")"
/usr/bin/clang++ -arch arm64 -O2 -std=c++20 -mmacosx-version-min=14.0 \
 -include stdexcept -I "$RADIO_ROOT/Vendor/Olivia/include" \
 "$RADIO_ROOT/script/olivia-helper.cpp" "$RADIO_ROOT/Vendor/Olivia/src/oliviamodem.cpp" \
 -Wl,-dead_strip -o "$OUTPUT"
