#!/bin/sh
. "$(dirname "$0")/lib.sh"

step "installing the Windows compiler and the Rust target"
run sudo apt-get install -y mingw-w64
run rustup target add x86_64-pc-windows-gnu
