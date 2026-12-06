#!/usr/bin/env bash

set -euo pipefail

echo "========================================"
echo "Starting cpackexample build and packaging"
echo "========================================"

SOURCE_DIR="/src"
BUILD_DIR="/tmp/cpack-build"
OUTPUT_DIR="/output"

mkdir -p "$OUTPUT_DIR"

rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR"

echo "[1/4] Configuring project..."

cmake -S "$SOURCE_DIR" -B "$BUILD_DIR" \
    -DCMAKE_BUILD_TYPE=Release

if [[ ! -f "$BUILD_DIR/CPackConfig.cmake" ]]; then
    echo "ERROR: CPackConfig.cmake was not generated!"
    exit 1
fi

echo "[2/4] Building project..."

cmake --build "$BUILD_DIR" --parallel "$(nproc)"

echo "[3/4] Generating packages..."

cd "$BUILD_DIR"
cpack --config "$BUILD_DIR/CPackConfig.cmake" --verbose

echo "[4/4] Copying packages to host..."

shopt -s nullglob

packages=(
    "$BUILD_DIR"/*.deb
    "$BUILD_DIR"/*.tar.gz
)

if [[ ${#packages[@]} -ne 2 ]]; then
    echo "ERROR: Expected one .deb and one .tar.gz package."
    exit 1
fi

cp "${packages[@]}" "$OUTPUT_DIR/"

echo "========================================"
echo "Packaging completed successfully!"
ls -lh "$OUTPUT_DIR"
echo "========================================"