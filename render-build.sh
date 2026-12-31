#!/usr/bin/env bash
set -e

export RUSTUP_HOME=/tmp/rustup
export CARGO_HOME=/tmp/cargo
export RUSTUP_INIT_SKIP_PATH_CHECK=yes

HOST="static.rust-lang.org"
FILE="rustup/dist/x86_64-unknown-linux-gnu/rustup-init"
curl -fL "https://${HOST}/${FILE}" -o /tmp/rustup-init
chmod +x /tmp/rustup-init
/tmp/rustup-init -y --no-modify-path

export PATH="$CARGO_HOME/bin:$PATH"

chmod +x tools/web-setup.sh tools/web-build.sh
./tools/web-setup.sh
./tools/web-build.sh
