#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUTPUT="${1:?output directory required}"
mkdir -p "$OUTPUT"
for name in rs41mod m10mod m10m20mod dfm09mod; do
 SOURCES=("$ROOT/Vendor/Radiosondes/$name.c" "$ROOT/Vendor/Radiosondes/demod_mod.c")
 if [[ "$name" == rs41mod ]]; then SOURCES+=("$ROOT/Vendor/Radiosondes/bch_ecc_mod.c"); fi
 /usr/bin/clang -arch arm64 -O2 -std=gnu99 -mmacosx-version-min=14.0 "${SOURCES[@]}" -lm -o "$OUTPUT/$name"
done
