#!/usr/bin/env bash
set -e

export RUSTUP_HOME=/tmp/rustup
export CARGO_HOME=/tmp/cargo
export RUSTUP_INIT_SKIP_PATH_CHECK=yes

curl --proto '=https' --tlsv1.2 -sSf https://rustup.rs | sh -s -- -y --no-modify-path
export PATH="$CARGO_HOME/bin:$PATH"

chmod +x tools/web-setup.sh tools/web-build.sh
./tools/web-setup.sh
./tools/web-build.sh
