#!/usr/bin/env bash
set -e -o pipefail

PROJECT_DIR="$(dirname "$(realpath "$0")")"
BUILD_DIR="${TMPDIR:-/tmp}/cpackexample-build"

function cleanup {
    rm -f -r "$BUILD_DIR"
}
trap cleanup EXIT

mkdir --parents "$BUILD_DIR" "${PROJECT_DIR}/dist"
cd "$BUILD_DIR"
cmake -DBUILD_SHARED_LIBS=ON -DCMAKE_BUILD_TYPE=Release "$PROJECT_DIR"
make package

mv cpackexample*.{deb,tar.gz} "${PROJECT_DIR}/dist"
