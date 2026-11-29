#!/usr/bin/env bash

set -euo pipefail

src_dir="$(cd "$(dirname "$0")" && pwd)"
build_dir="$src_dir/build/wasix32"

: "${WASIXCC_SYSROOT:?Set WASIXCC_SYSROOT to the absolute path to the WASIX32 sysroot}"
export WASIXCC_WASM_EXCEPTIONS="${WASIXCC_WASM_EXCEPTIONS:-yes}"
export WASIXCC_PIC="${WASIXCC_PIC:-yes}"
export WASIXCC_RUN_WASM_OPT="${WASIXCC_RUN_WASM_OPT:-no}"

cmake -S "$src_dir" -B "$build_dir" \
  -DCMAKE_TOOLCHAIN_FILE="$src_dir/wasix-toolchain.cmake" \
  -DCMAKE_BUILD_TYPE=Release \
  -DLIBUV_BUILD_SHARED=OFF
cmake --build "$build_dir" --target uv_a --parallel