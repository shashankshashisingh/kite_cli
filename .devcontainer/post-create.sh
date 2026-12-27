#!/usr/bin/env bash
set -euo pipefail

WORKSPACE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
UPSTREAM_DIR="${WORKSPACE_ROOT}/kite-cli"

if [ ! -d "${UPSTREAM_DIR}/.git" ]; then
  git clone --depth 1 --recurse-submodules https://github.com/zerodha/kite-cli.git "${UPSTREAM_DIR}"
else
  git -C "${UPSTREAM_DIR}" submodule update --init --recursive
fi

cd "${UPSTREAM_DIR}"
# The upstream rust-toolchain.toml selects the exact Rust toolchain it requires.
cargo build
